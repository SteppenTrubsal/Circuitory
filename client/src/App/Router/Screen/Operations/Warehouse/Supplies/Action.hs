module App.Router.Screen.Operations.Warehouse.Supplies.Action where

import           App.Router.Screen.Table.Type (FilterAction)
import           App.Type

import           Protocol.Warehouse           (Supply)


data SuppliesAct
  = Init
  | Load
  | Received (Result [Supply])
  | Filter FilterAction
