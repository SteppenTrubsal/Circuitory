module App.Router.Screen.Admin.Staff.EmployeeForm.View where

import           App.Router.Screen.Admin.Staff.EmployeeForm.Action
import           App.Router.Screen.Admin.Staff.EmployeeForm.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types


viewEmplForm :: Editor -> V EmplFormProps Editor EmplFormAct
viewEmplForm editor = vprops $ \old ->
  renderEditor (formSpec old) editor EmplFormAct
