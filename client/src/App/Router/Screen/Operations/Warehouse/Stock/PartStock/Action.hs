module App.Router.Screen.Operations.Warehouse.Stock.PartStock.Action where

import           App.Router.Screen.Table.Type (FilterAction)
import           App.Type

import           Protocol.Warehouse           (ComponentStock)


data PartStockAct
  = Init
  | Load
  | Received (Result [ComponentStock])
  | Filter FilterAction
