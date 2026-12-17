module App.Router.Screen.Operations.Check.CheckTarget.Action where

import           App.Type

import           Protocol.Production (CheckTarget)


data CheckTargetAct
  = Load
  | Received (Result CheckTarget)
