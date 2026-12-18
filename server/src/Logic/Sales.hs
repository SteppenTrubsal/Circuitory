{-# LANGUAGE OverloadedStrings #-}
module Logic.Sales where

import           Data.Foldable           (toList)
import           Data.List               (sortOn)
import           Data.Text               (Text)
import           Data.Time               (Day)

import qualified Db.Advanced.Sales       as D
import qualified Db.Types.Clients        as C
import           Db.Types.Common
import qualified Db.Types.CustomerOrders as O
import qualified Db.Types.DeviceModels   as M
import qualified Db.Types.Employees      as E
import           Db.Types.Enums
import qualified Db.Types.OrderLines     as L
import qualified Db.Types.Views          as V (OrderLineStock (..))

import           Logic.Catalog           (client)
import           Logic.Common

import qualified Protocol                as P
import qualified Protocol.Sales          as P

orderStatus :: OrderStatus -> P.OrderStatus
orderStatus OrderAccepted   = P.Accepted
orderStatus OrderProduction = P.InProd
orderStatus OrderReady      = P.ReadyToShip
orderStatus OrderPaused     = P.OrderPaused
orderStatus OrderCancelled  = P.OrderCancelled
orderStatus OrderCompleted  = P.OrderCompleted

working :: OrderStatus -> Bool
working s = s `elem` [OrderAccepted, OrderProduction, OrderReady]

requireWorking :: O.CustomerOrder -> Result ()
requireWorking o = ensure (working $ O.status o) "Заказ приостановлен или закрыт"

overdue :: Day -> O.CustomerOrder -> Bool
overdue today o = O.due_on o < today && O.status o `notElem` [OrderCompleted, OrderCancelled]

shippingLine :: D.Position -> P.ShippingLine
shippingLine (D.Position _ model (V.OrderLineStock _ _ ordered _ shipped stock) _) =
  P.ShippingLine (device model) (fromIntegral ordered) (fromIntegral shipped) (fromIntegral stock)

orderList :: Day -> [D.Sale] -> [P.OrderSummary]
orderList today = sortOn P.osDueOn . map summary
  where
    summary (D.Sale o c _ ps) = P.OrderSummary (number $ O.id o) (C.name c) (O.due_on o)
      (orderStatus $ O.status o) (sum $ fmap (P.slOrderedQty . shippingLine) ps)
      (sum $ fmap (P.slShippedQty . shippingLine) ps) (overdue today o)

order :: Day -> D.Sale -> P.Order
order today (D.Sale o c e ps) = P.Order (C.name c) (E.full_name e) (O.created_on o)
  (O.due_on o) (orderStatus $ O.status o) (O.pause_reason o) (overdue today o) (fmap row ps)
  where row p = P.OrderLine (shippingLine p) (fromIntegral $ V.received_qty $ D.stock p)

canCancel :: D.Sale -> Bool
canCancel s = O.status (D.header s) == OrderAccepted && all untouched (D.positions s)
  where untouched p = null (D.jobs p) && V.received_qty (D.stock p) == 0 && V.shipped_qty (D.stock p) == 0

terms :: D.Sale -> P.SaleTerms
terms s = P.SaleTerms (client $ D.client s) items (total $ fmap P.piAmount items) (canCancel s)
  where
    items = fmap priced (D.positions s)
    priced (D.Position l m _ _) = P.PricedItem (device m) (money $ L.unit_price l)
      (money $ L.unit_price l * fromIntegral (L.quantity l))

newOrder :: Day -> Id E.Employee -> P.NewOrder -> [M.DeviceModel]
         -> Result (O.OrderDetails, [O.LineDetails])
newOrder today actor (P.NewOrder raw due items) catalog = do
  validate (due >= today) "Срок заказа раньше даты оформления"
  customer <- entryId raw
  unique (map P.oiModelCode $ toList items)
  let resolve (P.OrderItem code qty cost) = do
        m <- findRow "Модель" ((== code) . M.code) catalog
        O.LineDetails (M.id m) <$> positive qty <*> price cost
  (,) (O.OrderDetails customer actor due) <$> traverse resolve (toList items)

type OrderChange = (OrderStatus, Maybe Text)

pauseOrder :: P.Pause -> D.Sale -> Result OrderChange
pauseOrder (P.Pause raw) s = do
  requireWorking (D.header s)
  reason <- required raw
  pure (OrderPaused, Just reason)

cancelOrder :: D.Sale -> Result OrderChange
cancelOrder s = do
  ensure (canCancel s) "Отмена возможна только до начала работ"
  pure (OrderCancelled, Nothing)

resumeOrder :: D.Sale -> Result OrderChange
resumeOrder s = do
  ensure (O.status (D.header s) == OrderPaused) "Заказ не приостановлен"
  pure (workingStatus s, Nothing)

recalculate :: D.Sale -> OrderStatus
recalculate s | working status = workingStatus s
              | otherwise = status
  where status = O.status (D.header s)

workingStatus :: D.Sale -> OrderStatus
workingStatus s
  | all ((<= 0) . remaining) stocks = OrderCompleted
  | all (\st -> V.on_hand_qty st >= remaining st) stocks = OrderReady
  | not (all (null . D.jobs) (D.positions s)) = OrderProduction
  | otherwise = OrderAccepted
  where
    stocks = fmap D.stock (D.positions s)
    remaining st = fromIntegral (V.ordered_qty st) - V.shipped_qty st
