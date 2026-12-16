{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TemplateHaskell   #-}
module App.Router.Usermenu.Logout.Model where

import           Control.Lens

import           Data.Text    (Text)

data LogoutModel = LogoutModel
  { _busy   :: Bool
  , _errMsg :: Text
  }
  deriving (Eq)
makeLenses ''LogoutModel

initLogout :: LogoutModel
initLogout = LogoutModel False ""
