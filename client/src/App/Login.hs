module App.Login where

import           App.Context
import           App.Login.Action
import           App.Login.Model
import           App.Login.Update
import           App.Login.View

import           Miso.Types

login :: Component AppContext () LoginModel LoginAction
login = (component initLoginModel updateLogin viewLogin) { mount = Just Prepare }
