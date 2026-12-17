{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.Order.View where

import           App.Router.Screen.Operations.Sales.Order.Action
import           App.Router.Screen.Operations.Sales.Order.Model
import           App.Router.Screen.Operations.Sales.Order.OrderPlan
import           App.Router.Screen.Operations.Sales.Order.PauseOrder
import           App.Router.Screen.Operations.Sales.Order.Props
import           App.Router.Screen.Operations.Sales.Order.ResumeOrder
import           App.Router.Screen.Operations.Sales.Order.SaleTerms
import           App.Router.Screen.Operations.Shared.Shipment
import           App.Router.Screen.Operations.Shared.Shipment.Props   (ShipmentProps (ShipmentProps))
import           App.Type
import           App.Utility

import           Control.Lens                                         ((^.))

import           Data.List.NonEmpty                                   (toList)

import           Miso.String                                          (ms)
import           Miso.Types                                           (mountWithProps_, vfrag, vprops)

import           Protocol
import           Protocol.Sales


viewOrder :: OrderModel -> V OrderProps OrderModel OrderAct
viewOrder model = vprops $ \props -> remote Load (model ^. order) (orderCard props)

orderCard :: OrderProps -> Order -> V p m a
orderCard props item = vfrag
  [ title ("Заказ №" <> str number) $
      [status stage] ++
      [mountWithProps_ "pause" number pauseOrder | role SalesProc && active] ++
      [mountWithProps_ "resume" number resumeOrder | role ProdLead && stage == OrderPaused]
  , pause (oPauseReason item)
  , box "panel"
      [ txt (oClientName item)
      , facts [("Менеджер", oManagerName item), ("Создан", day (oCreatedOn item))]
      , due (oDueOn item) (oOverdue item)
      ]
  , panel "Позиции"
      [ table headers (map (orderLine section (role Warehouse)) (toList (oLines item))) ]
  , if role SalesProc
      then panel "Условия продажи" [mountWithProps_ "terms" section saleTerms]
      else blank
  , if role ProdLead
      then panel "Производство" [mountWithProps_ "plan" section orderPlan]
      else blank
  , orderLinks props
  ]
  where
    number = orderNumber props
    stage = oStatus item
    role = has (viewer props)
    active = notElem stage [OrderCompleted, OrderPaused, OrderCancelled]
    section = OrderSectionProps number active
    headers = ["Модель", "Заказано", "Принято", "Отгружено", "На складе"] ++
      ["Отгрузка" | role Warehouse]

orderLine :: OrderSectionProps -> Bool -> OrderLine -> [V p m a]
orderLine section warehouse (OrderLine line received) =
  [ txt (device (slModel line))
  , quantity (slOrderedQty line)
  , quantity received
  , quantity (slShippedQty line)
  , quantity (slOnHandQty line)
  ] ++ [ship | warehouse]
  where
    key = "ship" <> encodeParam (dCode (slModel line))
    ship
      | not (actionsEnabled section) = hint "Недоступно"
      | slOnHandQty line <= 0        = hint "Нет остатка"
      | otherwise = mountWithProps_ (ms key) (ShipmentProps (sectionNumber section) line) shipment

orderLinks :: OrderProps -> V p m a
orderLinks props = box "actions" $
  [link ("/assignments?orderNumber=" <> number) "Мои задания по заказу" | role Assembler] ++
  [link ("/quality?orderNumber=" <> number) "Проверки заказа" | role Quality] ++
  [link ("/warehouse?tab=history&type=products&orderNumber=" <> number) "Движения продукции" | role Warehouse]
  where
    number = str (orderNumber props)
    role = has (viewer props)
