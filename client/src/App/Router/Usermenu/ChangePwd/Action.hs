module App.Router.Usermenu.ChangePwd.Action where

import           App.Type

import           Data.Text (Text)

data PasswordChangeAction
  = Old Text
  | New Text
  | Repeat Text
  | Save
  | Finished (Result Text)
