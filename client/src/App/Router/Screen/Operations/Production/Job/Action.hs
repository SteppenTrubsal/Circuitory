module App.Router.Screen.Operations.Production.Job.Action where

import           App.Type

import           Protocol.Production (Job)


data JobAct
  = Load
  | Received (Result Job)
