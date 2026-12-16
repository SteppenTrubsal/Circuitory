{-# LANGUAGE TemplateHaskell   #-}
{-# LANGUAGE OverloadedStrings #-}
module App.Router.Usermenu.ChangePwd.Model where

import           Control.Lens

import           Data.Text    (Text)

data ChangePwdModel = ChangePwdModel
  { _currPwd :: Text
  , _newPwd  :: Text
  , _confirm :: Text
  , _busy    :: Bool
  , _errMsg  :: Text
  }
  deriving (Eq)
makeLenses ''ChangePwdModel


initChangePwdModel :: ChangePwdModel
initChangePwdModel
  = ChangePwdModel "" "" "" False ""
