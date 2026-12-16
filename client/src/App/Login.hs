module App.Login where

import           App.Login.Action
import           App.Login.Model
import           App.Login.Update
import           App.Login.View
import           App.Type.Miso

import           Miso.Types

login :: C () LoginModel LoginAction
login = (component initLoginModel updateLogin viewLogin) { mount = Just Prepare }
