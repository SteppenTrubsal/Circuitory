module App.Router.Screen.Admin.Staff.Employees where
import           App.Router.Screen.Admin.Staff.Employees.Action
import           App.Router.Screen.Admin.Staff.Employees.Model
import           App.Router.Screen.Admin.Staff.Employees.Update
import           App.Router.Screen.Admin.Staff.Employees.View
import           App.Type

import           Miso.Types


employees :: C Page EmplsModel EmplsAct
employees =
  (component initEmployeesModel updateEmpls viewEmpls)
    { mount = Just Init }
