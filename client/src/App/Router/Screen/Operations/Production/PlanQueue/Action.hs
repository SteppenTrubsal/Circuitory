module App.Router.Screen.Operations.Production.PlanQueue.Action where

import           App.Router.Screen.Table.Type (FilterAction)
import           App.Type

import           Protocol.Production          (Planning)


data PlanQueueAct
  = Init
  | Load
  | Received (Result [Planning])
  | Filter FilterAction
