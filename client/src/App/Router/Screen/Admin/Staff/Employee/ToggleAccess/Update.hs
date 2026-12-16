module App.Router.Screen.Admin.Staff.Employee.ToggleAccess.Update where

import           App.Router.Screen.Admin.Staff.Employee.ToggleAccess.Action
import           App.Router.Screen.Admin.Staff.Employee.ToggleAccess.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Effect
import           Miso.State


updateToggleAcc :: ToggleAccAct -> E ToggleAccProps Editor ToggleAccAct
updateToggleAcc (ToggleAccAct act) = do
  key   <- getProps
  state <- get
  edit (formSpec key) state id ToggleAccAct act
