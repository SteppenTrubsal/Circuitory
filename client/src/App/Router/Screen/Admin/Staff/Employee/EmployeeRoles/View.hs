module App.Router.Screen.Admin.Staff.Employee.EmployeeRoles.View where

import           App.Router.Screen.Admin.Staff.Employee.EmployeeRoles.Action
import           App.Router.Screen.Admin.Staff.Employee.EmployeeRoles.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types


viewEmplRoles :: Editor -> V EmplRolesProps Editor EmployeeRolesAction
viewEmplRoles editor = vprops $ \key ->
  renderEditor (formSpec key) editor EmployeeRolesAction
