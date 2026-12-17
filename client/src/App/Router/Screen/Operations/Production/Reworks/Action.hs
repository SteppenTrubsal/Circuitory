module App.Router.Screen.Operations.Production.Reworks.Action where

import           App.Router.Screen.Table.Type (FilterAction)
import           App.Type

import           Protocol.Production          (ReworkSummary)


data ReworksAct
  = Init
  | Load
  | Received (Result [ReworkSummary])
  | Filter FilterAction
