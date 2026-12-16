module App.Router.Screen.Admin.Staff.Employee.ToggleAccess where

import           App.Router.Screen.Admin.Staff.Employee.ToggleAccess.Action
import           App.Router.Screen.Admin.Staff.Employee.ToggleAccess.Props
import           App.Router.Screen.Admin.Staff.Employee.ToggleAccess.Update
import           App.Router.Screen.Admin.Staff.Employee.ToggleAccess.View
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types


toggleAccess :: C ToggleAccProps Editor ToggleAccAct
toggleAccess = component emptyEditor updateToggleAcc viewToggleAcc
