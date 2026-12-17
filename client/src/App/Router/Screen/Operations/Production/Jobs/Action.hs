module App.Router.Screen.Operations.Production.Jobs.Action where

import           App.Router.Screen.Table.Type (FilterAction)
import           App.Type

import           Protocol.Production          (JobSummary)


data JobsAct
  = Init
  | Load
  | Received (Result [JobSummary])
  | Filter FilterAction
