module App.Router.Screen.Operations.Warehouse.Materials.Action where

import           App.Router.Screen.Table.Type (FilterAction)
import           App.Type

import           Protocol.Warehouse           (IssueLine)


data MaterialsAct
  = Init
  | Load
  | Received (Result [IssueLine])
  | Filter FilterAction
