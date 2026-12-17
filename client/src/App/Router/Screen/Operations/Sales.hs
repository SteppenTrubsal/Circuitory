{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales (sales) where

import           App.Router.Screen.Operations.Sales.NewOrder
import           App.Router.Screen.Operations.Sales.Order
import           App.Router.Screen.Operations.Sales.Order.Props
import           App.Router.Screen.Operations.Sales.Orders
import           App.Router.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                   ((^.))

import           Data.Text                                      (Text)

import           Miso.Types                                     ((+>), mountWithProps_, vfrag)

import           Protocol
import           Protocol.Session                               (mName)


sales :: Page -> [Text] -> V p m a
sales page [] = vfrag
  [ title "Заказы" [primaryLink "/orders/new" "Новый заказ" | has (user page) SalesProc]
  , mountWithProps_ "orders" page orders
  ]
sales page ["new"] =
  back "/orders" "Заказы"
    [ title "Новый заказ" []
    , hint ("Оформляет " <> user page ^. mName)
    , "new" +> newOrder
    ]
sales page [raw] | Just number <- parseNumber raw =
  back "/orders" "Заказы"
    [ mountWithProps_ "order" (OrderProps number (user page)) order ]
sales _ _ = notFound
