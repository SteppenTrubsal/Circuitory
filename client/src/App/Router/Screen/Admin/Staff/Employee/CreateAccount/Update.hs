module App.Router.Screen.Admin.Staff.Employee.CreateAccount.Update where

import           App.Router.Screen.Admin.Staff.Employee.CreateAccount.Action
import           App.Router.Screen.Admin.Staff.Employee.CreateAccount.Model
import           App.Router.Screen.Editor
import           App.Type

import           Data.Text                                                   (Text)

import           Miso.Effect
import           Miso.State

updateCreateAcc :: CreateAccAct -> E Text Editor CreateAccAct
updateCreateAcc (CreateAccAct act) = do
  key   <- getProps
  state <- get
  edit (formSpec key) state id CreateAccAct act
