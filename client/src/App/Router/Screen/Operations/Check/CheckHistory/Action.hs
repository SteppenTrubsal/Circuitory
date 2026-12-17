module App.Router.Screen.Operations.Check.CheckHistory.Action where

import           App.Router.Screen.Table.Type (FilterAction)
import           App.Type

import           Protocol.Production          (CheckHistoryEntry)


data CheckHistoryAct
  = Init
  | Load
  | Received (Result [CheckHistoryEntry])
  | Filter FilterAction
