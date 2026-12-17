module App.Router.Screen.Admin.Staff.Employees.Action where

import           App.Router.Screen.Table.Type
import           App.Type

import           Protocol
import           Protocol.Employee

data EmplsAct
  = Init
  | Load
  | Received (Result [DirectoryEntry Employee])
  | Filter FilterAction
