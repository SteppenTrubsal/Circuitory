module App.Router.Usermenu.Logout.Action where

import           App.Type

import           Data.Text

data LogoutAction
  = SignOut
  | Finished (Result Text)
