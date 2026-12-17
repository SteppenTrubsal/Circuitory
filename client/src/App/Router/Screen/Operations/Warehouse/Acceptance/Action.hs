module App.Router.Screen.Operations.Warehouse.Acceptance.Action where

import           App.Router.Screen.Table.Type (FilterAction)
import           App.Type

import           Protocol.Warehouse           (Acceptance)


data AcceptanceAct
  = Init
  | Load
  | Received (Result [Acceptance])
  | Filter FilterAction
