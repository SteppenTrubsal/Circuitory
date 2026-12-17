module App.Router.Screen.Operations.Check.CheckQueue.Action where

import           App.Router.Screen.Table.Type (FilterAction)
import           App.Type

import           Protocol.Production          (QueuedCheck)


data CheckQueueAct
  = Init
  | Load
  | Received (Result [QueuedCheck])
  | Filter FilterAction
