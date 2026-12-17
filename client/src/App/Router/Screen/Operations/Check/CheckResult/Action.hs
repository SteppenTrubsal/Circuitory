module App.Router.Screen.Operations.Check.CheckResult.Action where

import           App.Type

import           Protocol.Production (CheckReport)


data CheckResultAct
  = Load
  | Received (Result CheckReport)
