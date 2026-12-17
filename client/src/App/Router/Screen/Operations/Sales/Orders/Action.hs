module App.Router.Screen.Operations.Sales.Orders.Action where

import           App.Router.Screen.Table.Type (FilterAction)
import           App.Type

import           Protocol.Sales               (OrderSummary)


data OrdersAct
  = Init
  | Load
  | Received (Result [OrderSummary])
  | Filter FilterAction
