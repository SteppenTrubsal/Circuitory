module App.Router.Screen.Operations.Warehouse.Stock.ProductStock.Action where

import           App.Router.Screen.Table.Type (FilterAction)
import           App.Type

import           Protocol.Warehouse           (ProductStock)


data ProductStockAct
  = Init
  | Load
  | Received (Result [ProductStock])
  | Filter FilterAction
