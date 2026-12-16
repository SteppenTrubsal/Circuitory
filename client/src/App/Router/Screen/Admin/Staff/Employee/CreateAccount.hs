module App.Router.Screen.Admin.Staff.Employee.CreateAccount where

import           App.Router.Screen.Admin.Staff.Employee.CreateAccount.Action
import           App.Router.Screen.Admin.Staff.Employee.CreateAccount.Update
import           App.Router.Screen.Admin.Staff.Employee.CreateAccount.View
import           App.Router.Screen.Editor
import           App.Type

import           Data.Text                                                   (Text)

import           Miso.Types

createAccount :: C Text Editor CreateAccAct
createAccount = component emptyEditor updateCreateAcc viewCreateAcc
