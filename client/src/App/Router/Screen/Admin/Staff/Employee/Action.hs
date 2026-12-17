module App.Router.Screen.Admin.Staff.Employee.Action where

import           App.Type

import           Protocol.Employee


data EmplAct
  = Load
  | Received (Result Employee)
