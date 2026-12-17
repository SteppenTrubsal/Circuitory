module App.Router.Screen.Operations.Warehouse.Movements.Action where

import           App.Router.Screen.Table.Type (FilterAction)
import           App.Type

import           Protocol.Warehouse           (Movement)


data MovementsAct
  = Init
  | Load
  | Received (Result [Movement])
  | Filter FilterAction
