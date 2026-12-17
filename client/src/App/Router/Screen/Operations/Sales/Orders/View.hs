{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.Orders.View where

import           App.Router.Screen.Operations.Sales.Orders.Action
import           App.Router.Screen.Operations.Sales.Orders.Model
import           App.Router.Screen.Table                          (listing, openOptions)
import           App.Type
import           App.Utility

import           Control.Lens                                     ((^.))

import           Data.List                                        (sortOn)
import           Data.Text                                        (Text)

import           Protocol
import           Protocol.Sales


viewOrders :: OrdersModel -> V Page OrdersModel OrdersAct
viewOrders model = remote Load (model ^. orders) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "Заказов пока нет"
    (openOptions ["accepted", "production", "ready", "paused", "completed", "cancelled"])
    True
    ["Заказ", "Клиент", "Срок", "Статус", "Заказано", "Отгружено"]
    (map orderRow (sortOn (\x -> (osDueOn x, osNumber x)) rows))

orderRow :: OrderSummary -> (Text, Text, Bool, [V p m a])
orderRow item =
  ( str (osNumber item) <> " " <> osClientName item
  , wireCode (osStatus item)
  , osOverdue item
  , [ orderLink (osNumber item)
    , txt (osClientName item)
    , due (osDueOn item) (osOverdue item)
    , status (osStatus item)
    , quantity (osOrderedQty item)
    , quantity (osShippedQty item)
    ]
  )
