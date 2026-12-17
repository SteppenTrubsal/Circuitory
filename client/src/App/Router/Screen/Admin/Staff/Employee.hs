module App.Router.Screen.Admin.Staff.Employee where

import           App.Router.Screen.Admin.Staff.Employee.Action
import           App.Router.Screen.Admin.Staff.Employee.Model
import           App.Router.Screen.Admin.Staff.Employee.Update
import           App.Router.Screen.Admin.Staff.Employee.View
import           App.Type

import           Data.Text                                     (Text)

import           Miso.Types

employee :: C Text EmplModel EmplAct
employee =
  (component initEmployee updateEmployee viewEmpl)
    { mount = Just Load }
