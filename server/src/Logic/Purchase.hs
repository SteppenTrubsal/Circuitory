{-# LANGUAGE OverloadedStrings #-}
module Logic.Purchase where

import           Data.Foldable               (toList)
import           Data.List                   (sortOn)
import qualified Data.Map.Strict             as Map
import           Data.Scientific             (Scientific)
import           Data.Time                   (Day, TimeZone)

import qualified Db.Advanced.Catalog         as C
import qualified Db.Advanced.Production      as B
import qualified Db.Advanced.Purchase        as D
import           Db.Types.Common
import qualified Db.Types.ComponentMovements as CM
import qualified Db.Types.Components         as Part
import qualified Db.Types.CustomerOrders     as O
import qualified Db.Types.Employees          as E
import           Db.Types.Enums
import qualified Db.Types.ProductionJobs     as J
import qualified Db.Types.PurchaseLines      as L
import qualified Db.Types.Purchases          as Buy
import qualified Db.Types.ReworkJobs         as R
import qualified Db.Types.Suppliers          as S

import           Logic.Catalog               (item, supplier)
import           Logic.Common
import           Logic.Production.Materials
import           Logic.Production.Work       (works)
import           Logic.Sales                 (working)

import qualified Protocol                    as P
import qualified Protocol.Purchase           as P
import qualified Protocol.Warehouse          as W

purchaseStatus :: PurchaseStatus -> P.PurchaseStatus
purchaseStatus PurchaseOrdered   = P.Ordered
purchaseStatus PurchasePartial   = P.PartiallyReceived
purchaseStatus PurchaseReceived  = P.PurchaseReceived
purchaseStatus PurchaseCancelled = P.PurchaseCancelled

inTransit :: D.Purchase -> Bool
inTransit p = Buy.status (D.header p) `elem` [PurchaseOrdered, PurchasePartial]

purchaseList :: Day -> [D.Purchase] -> [P.PurchaseSummary]
purchaseList today docs = sortOn P.psExpectedOn
  [P.PurchaseSummary (number $ Buy.id p) (S.name $ D.supplier doc) (E.full_name $ D.manager doc)
    (Buy.expected_on p) (purchaseStatus $ Buy.status p) (length $ filter ((== 0) . D.remaining) ls)
    (length ls) (inTransit doc && Buy.expected_on p < today)
  | doc <- docs, let p = D.header doc, let ls = toList $ D.supplies doc]

purchase :: TimeZone -> (D.Purchase, [D.Receipt]) -> P.Purchase
purchase zone (D.Purchase p partner worker ls, receipts) =
  P.Purchase (P.deDetails $ supplier partner) (E.full_name worker) (Buy.created_on p)
    (Buy.expected_on p) (purchaseStatus $ Buy.status p) items (total $ fmap P.plAmount items)
  where
    items = fmap line ls
    line (D.Supply l c received rest) = P.PurchaseLine (item c) (quantity $ L.quantity l)
      (quantity received) (quantity rest) (money $ L.unit_price l) (money $ L.quantity l * L.unit_price l)
      [P.Receipt (timestamp zone $ CM.occurred_at m) (quantity $ CM.quantity m) (E.full_name e)
      | (m, e) <- receipts, CM.purchase_line_id m == Just (L.id l)]

newPurchase :: Day -> Id E.Employee -> P.NewPurchase -> [Part.Component]
            -> Result (Buy.PurchaseDetails, [Buy.LineDetails])
newPurchase today actor (P.NewPurchase raw due items) catalog = do
  validate (due >= today) "Срок поставки раньше даты оформления"
  partner <- entryId raw
  unique (map P.piSku $ toList items)
  let resolve (P.PurchaseItem sku qty cost) = do
        c <- findRow "Компонент" ((== sku) . Part.sku) catalog
        Buy.LineDetails (Part.id c) <$> amount qty <*> price cost
  (,) (Buy.PurchaseDetails partner actor due) <$> traverse resolve (toList items)

cancelPurchase :: D.Purchase -> Result PurchaseStatus
cancelPurchase p = do
  ensure (Buy.status (D.header p) == PurchaseOrdered && all ((== 0) . D.received) (D.supplies p))
    "Отмена возможна только до первого поступления"
  pure PurchaseCancelled

supplies :: [D.Purchase] -> [W.Supply]
supplies docs = sortOn W.sExpectedOn
  [W.Supply (number $ Buy.id p) (S.name $ D.supplier doc) (Buy.expected_on p)
    (item c) (quantity $ L.quantity l) (quantity received) (quantity rest)
  | doc <- docs, inTransit doc, let p = D.header doc
  , D.Supply l c received rest <- toList $ D.supplies doc, rest > 0]

receive :: Id E.Employee -> W.Transfer -> D.Purchase
        -> Result (Id L.PurchaseLine, CM.MovementDetails, PurchaseStatus)
receive actor (W.Transfer sku q) p = do
  ensure (inTransit p) "Закупка закрыта"
  qty <- amount q
  targetLine <- findRow "Строка закупки" ((== sku) . P.iSku . item . D.component) (toList $ D.supplies p)
  ensure (qty <= D.remaining targetLine) "Поступление превышает остаток поставки"
  let key = L.id $ D.line targetLine
      complete l = D.remaining l == (if L.id (D.line l) == key then qty else 0)
      next = if all complete (D.supplies p) then PurchaseReceived else PurchasePartial
  pure (key, CM.MovementDetails (C.partId $ D.component targetLine) qty actor, next)

needs :: ([B.Batch], [D.Purchase], Id Part.Component -> Scientific) -> P.Needs
needs (batches, docs, balance) = P.Needs components repairs
  where
    active = filter (working . O.status . B.order) batches
    consumption = Map.fromListWith combine
      [(C.partId c, (item c, qty)) | b <- active, J.status (B.job b) `elem` [JobPlanned, JobAssembling]
       , m <- materials (B.Work b Nothing), let c = part m, Just qty <- [remaining m], qty > 0]
    combine (c,x) (_,y) = (c, x+y)
    expected = Map.fromListWith (+)
      [(C.partId (D.component l), D.remaining l) | p <- docs, inTransit p, l <- toList $ D.supplies p]
    components =
      [P.Need c (quantity qty) (quantity stock) (quantity coming) (quantity $ max 0 $ qty - stock - coming)
      | (key, (c, qty)) <- Map.toList consumption, let stock = balance key
      , let coming = Map.findWithDefault 0 key expected]
    repairs =
      [P.RepairNeed (number $ R.id r) (device $ B.deviceModel b) (R.work_description r)
        [P.IssuedPart name unit (quantity $ net m) | m <- materials w, net m > 0, let P.Item _ name unit = item (part m)]
      | b <- active, w@(B.Work _ (Just repair)) <- works b, let r = B.rework repair
      , R.status r `elem` [ReworkAssigned, ReworkInProgress]]
