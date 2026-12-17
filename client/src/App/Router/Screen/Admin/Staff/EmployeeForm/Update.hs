module App.Router.Screen.Admin.Staff.EmployeeForm.Update where

import           App.Router.Screen.Admin.Staff.EmployeeForm.Action
import           App.Router.Screen.Admin.Staff.EmployeeForm.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Effect
import           Miso.State


updateEmplForm :: EmplFormAct -> E EmplFormProps Editor EmplFormAct
updateEmplForm (EmplFormAct act) = do
  old   <- getProps
  state <- get
  edit (formSpec old) state id EmplFormAct act
