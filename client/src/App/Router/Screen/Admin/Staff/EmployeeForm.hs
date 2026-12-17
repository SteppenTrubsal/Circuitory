module App.Router.Screen.Admin.Staff.EmployeeForm where

import           App.Router.Screen.Admin.Staff.EmployeeForm.Action
import           App.Router.Screen.Admin.Staff.EmployeeForm.Props
import           App.Router.Screen.Admin.Staff.EmployeeForm.Update
import           App.Router.Screen.Admin.Staff.EmployeeForm.View
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types


employeeForm :: C EmplFormProps Editor EmplFormAct
employeeForm = component emptyEditor updateEmplForm viewEmplForm
