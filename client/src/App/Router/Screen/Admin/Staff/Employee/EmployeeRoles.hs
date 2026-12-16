module App.Router.Screen.Admin.Staff.Employee.EmployeeRoles where

import           App.Router.Screen.Admin.Staff.Employee.EmployeeRoles.Action
import           App.Router.Screen.Admin.Staff.Employee.EmployeeRoles.Props
import           App.Router.Screen.Admin.Staff.Employee.EmployeeRoles.Update
import           App.Router.Screen.Admin.Staff.Employee.EmployeeRoles.View
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types

employeeRoles :: C EmplRolesProps Editor EmployeeRolesAction
employeeRoles = component emptyEditor updateEmplRoles viewEmplRoles
