module App.Router.Screen.Admin.Staff.Employee.ToggleAccess.View where

import           App.Router.Screen.Admin.Staff.Employee.ToggleAccess.Action
import           App.Router.Screen.Admin.Staff.Employee.ToggleAccess.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types

viewToggleAcc :: Editor -> V ToggleAccProps Editor ToggleAccAct
viewToggleAcc editor = vprops $ \key ->
  renderEditor (formSpec key) editor ToggleAccAct
