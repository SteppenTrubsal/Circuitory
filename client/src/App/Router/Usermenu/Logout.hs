module App.Router.Usermenu.Logout where

import           App.Router.Usermenu.Logout.Action
import           App.Router.Usermenu.Logout.Model
import           App.Router.Usermenu.Logout.Update
import           App.Router.Usermenu.Logout.View
import           App.Type.Miso

import           Miso.Types

logout :: C () LogoutModel LogoutAction
logout = component initLogout updateLogout viewLogout
