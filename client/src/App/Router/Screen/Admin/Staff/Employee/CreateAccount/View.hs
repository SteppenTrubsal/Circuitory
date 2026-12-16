module App.Router.Screen.Admin.Staff.Employee.CreateAccount.View where

import           App.Router.Screen.Admin.Staff.Employee.CreateAccount.Action
import           App.Router.Screen.Admin.Staff.Employee.CreateAccount.Model
import           App.Router.Screen.Editor
import           App.Type

import           Data.Text                                                   (Text)

import           Miso.Types


viewCreateAcc :: Editor -> V Text Editor CreateAccAct
viewCreateAcc editor = vprops $ \key ->
  renderEditor (formSpec key) editor CreateAccAct
