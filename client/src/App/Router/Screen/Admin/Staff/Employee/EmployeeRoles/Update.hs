module App.Router.Screen.Admin.Staff.Employee.EmployeeRoles.Update where

import           App.Router.Screen.Admin.Staff.Employee.EmployeeRoles.Action
import           App.Router.Screen.Admin.Staff.Employee.EmployeeRoles.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Effect
import           Miso.State

updateEmplRoles :: EmployeeRolesAction -> E EmplRolesProps Editor EmployeeRolesAction
updateEmplRoles (EmployeeRolesAction act) = do
  key   <- getProps
  state <- get
  edit (formSpec key) state id EmployeeRolesAction act
