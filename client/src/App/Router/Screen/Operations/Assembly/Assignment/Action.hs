module App.Router.Screen.Operations.Assembly.Assignment.Action where

import           App.Type

import           Protocol.Production (Assignment)


data AssignmentAct
  = Load
  | Received (Result Assignment)
