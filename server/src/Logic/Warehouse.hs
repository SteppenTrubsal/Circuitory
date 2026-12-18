{-# LANGUAGE OverloadedStrings #-}
module Logic.Warehouse where

import           Data.Foldable               (toList)
import           Data.Int                    (Int32)
import           Data.List                   (sortOn)
import           Data.Maybe                  (isNothing)
import           Data.Ord                    (Down (..))
import           Data.Scientific             (Scientific)
import           Data.Text                   (Text)
import           Data.Time                   (TimeZone)

import qualified Db.Advanced.Catalog         as C
import           Db.Advanced.Common          (groupByKey)
import qualified Db.Advanced.Production      as D
import qualified Db.Advanced.Sales           as S
import qualified Db.Advanced.Warehouse       as W
import qualified Db.Types.Clients            as Client
import           Db.Types.Common
import qualified Db.Types.ComponentMovements as CM
import qualified Db.Types.Components         as Part
import qualified Db.Types.CustomerOrders     as O
import qualified Db.Types.DeviceModels       as M
import qualified Db.Types.Employees          as E
import           Db.Types.Enums
import qualified Db.Types.OrderLines         as L
import qualified Db.Types.ProductionJobs     as J
import qualified Db.Types.ProductMovements   as PM
import qualified Db.Types.QualityChecks      as Q
import qualified Db.Types.ReworkJobs         as R

import           Logic.Catalog               (item)
import           Logic.Common
import           Logic.Production.Materials
import           Logic.Production.Work
import           Logic.Sales                 (requireWorking, shippingLine, working)

import qualified Protocol                    as P
import qualified Protocol.Sales              as P
import qualified Protocol.Warehouse          as P

type Stock = Id Part.Component -> Scientific

canIssue :: D.Work -> Bool
canIssue (D.Work b repair) = working (O.status $ D.order b) && case repair of
  Nothing -> J.status (D.job b) `elem` [JobPlanned, JobAssembling]
  Just r  -> J.status (D.job b) == JobQuality && R.status (D.rework r) `elem` [ReworkAssigned, ReworkInProgress]

issueLines :: ([D.Batch], Stock) -> [P.IssueLine]
issueLines (batches, stock) =
  [P.IssueLine (workInfo w) (number $ O.id o) (E.full_name $ worker w) (item $ part m)
    (quantity <$> needed m) (quantity balance) (quantity $ issued m) (quantity $ returned m)
    (quantity $ returnLimit m) (canIssue w && balance > 0) (returnLimit m > 0) (O.pause_reason o)
  | b <- batches, J.status (D.job b) /= JobCompleted, let o = D.order b
  , w <- works b, m <- materials w, let balance = stock (C.partId $ part m)]

transfer :: ComponentMovementKind -> Id E.Employee -> P.Transfer -> (D.Work, Stock)
         -> Result (D.Target, CM.MovementDetails)
transfer kind actor (P.Transfer sku raw) (w@(D.Work b _), balance) = do
  qty <- amount raw
  ensure (J.status (D.job b) /= JobCompleted) "Партия закрыта"
  m <- findRow "Компонент спецификации" ((== sku) . P.iSku . item . part) (materials w)
  let key = C.partId $ part m
  case kind of
    ComponentIssue -> do
      ensure (canIssue w) "Для этого задания выдача сейчас недоступна"
      ensure (qty <= balance key) "Недостаточно компонентов на складе"
    ComponentReturn -> ensure (qty <= returnLimit m) "Возврат превышает неиспользованный остаток"
    ComponentReceipt -> reject "Для поступления нужна закупка"
  pure (target w, CM.MovementDetails key qty actor)

acceptance :: [D.Batch] -> [P.Acceptance]
acceptance bs =
  [P.Acceptance (number $ Q.id q) (number $ J.id $ D.job b) (fromIntegral $ Q.cycle_no q)
    (number $ O.id $ D.order b) (device $ D.deviceModel b) (fromIntegral $ Q.good_qty q)
    (O.pause_reason $ D.order b)
  | b <- bs, i <- D.checks b, let q = D.result i, Q.good_qty q > 0, not (D.accepted i)]

accept :: (D.Batch, D.Inspection) -> Result W.Acceptance
accept (b, i) = do
  requireWorking (D.order b)
  let q = D.result i
  ensure (Q.good_qty q > 0 && not (D.accepted i)) "Нет годных устройств для приёмки"
  pure (O.id $ D.order b, Q.id q, J.order_line_id $ D.job b, Q.good_qty q)

shipLimit :: P.ShippingLine -> Int
shipLimit l = min (P.slOnHandQty l) (P.slOrderedQty l - P.slShippedQty l)

shipping :: [S.Sale] -> [P.Shipment]
shipping docs = sortOn P.sDueOn
  [P.Shipment (number $ O.id o) (Client.name $ S.client s) (O.due_on o) l (O.pause_reason o)
  | s <- docs, let o = S.header s, p <- toList $ S.positions s, let l = shippingLine p, shipLimit l > 0]

ship :: P.Dispatch -> S.Sale -> Result (Id L.OrderLine, Int32)
ship (P.Dispatch code qty) s = do
  requireWorking (S.header s)
  count <- positive qty
  p <- findRow "Позиция заказа" ((== code) . M.code . S.model) (toList $ S.positions s)
  ensure (qty <= shipLimit (shippingLine p)) "Отгрузка превышает остаток по строке заказа"
  pure (L.id $ S.line p, count)

componentStock :: ([C.Part], Stock) -> [P.ComponentStock]
componentStock (catalog, stock) = [P.ComponentStock (item p) (quantity $ stock $ C.partId p) | p <- catalog]

productStock :: ([M.DeviceModel], [S.Sale]) -> [P.ProductStock]
productStock (catalog, docs) = map summary catalog
  where
    byModel = groupByKey (M.id . S.model) [p | s <- docs, p <- toList $ S.positions s]
    summary m =
      let ls = [P.LineStock (number $ L.order_id $ S.line p) qty
               | p <- byModel (M.id m), let qty = P.slOnHandQty $ shippingLine p, qty > 0]
      in P.ProductStock (device m) (sum $ map P.lsQuantity ls) ls

componentHistory :: TimeZone -> Maybe (Id O.CustomerOrder) -> Maybe Text
                 -> [W.ComponentEntry] -> [P.Movement]
componentHistory zone order sku entries =
  [P.Movement (timestamp zone $ CM.occurred_at m) (code <> " · " <> name)
    (change m (quantity $ CM.quantity m) unit) (basis ref) (number <$> key) (E.full_name e)
  | W.ComponentEntry m partInfo e key ref <- sortOn latest entries, isNothing order || order == key
  , let P.Item code name unit = item partInfo, maybe True (== code) sku]
  where
    latest (W.ComponentEntry m _ _ _ _) = Down (CM.occurred_at m, CM.id m)
    change m = case CM.kind m of
      ComponentIssue   -> P.IssuedParts
      ComponentReceipt -> P.ReceivedParts
      ComponentReturn  -> P.ReturnedParts
    basis (W.Supply k)   = "Закупка №" <> handle k
    basis (W.Assembly k) = "Сборка №" <> handle k
    basis (W.Repair k)   = "Доработка №" <> handle k

productHistory :: TimeZone -> Maybe (Id O.CustomerOrder) -> Maybe Text -> [W.ProductEntry] -> [P.Movement]
productHistory zone order model entries =
  [P.Movement (timestamp zone $ PM.occurred_at m) (M.code d <> " · " <> M.name d) change basis
    (Just $ number key) (E.full_name e)
  | W.ProductEntry m d e key <- sortOn latest entries, maybe True (== key) order, maybe True (== M.code d) model
  , let n = fromIntegral $ PM.quantity m
        (change, basis) = case PM.quality_check_id m of
          Just k  -> (P.AcceptedProducts n, "Проверка №" <> handle k)
          Nothing -> (P.ShippedProducts n, "Заказ №" <> handle key)]
  where latest (W.ProductEntry m _ _ _) = Down (PM.occurred_at m, PM.id m)
