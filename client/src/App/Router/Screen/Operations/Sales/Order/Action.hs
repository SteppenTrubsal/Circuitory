module App.Router.Screen.Operations.Sales.Order.Action where

import           App.Type

import           Protocol.Sales (Order)


data OrderAct
  = Load
  | Received (Result Order)
