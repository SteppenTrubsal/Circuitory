{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TemplateHaskell   #-}
module App.Login.Model where
import           Control.Lens (makeLenses)

import           Data.Text    (Text)

import           Miso.Types


data LoginModel = LoginModel
  { _name     :: Text
  , _pwd      :: Text
  , _busy     :: Bool
  , _err      :: Text
  , _returnTo :: Maybe URI
  }
  deriving (Eq)
makeLenses ''LoginModel

initLoginModel :: LoginModel
initLoginModel = LoginModel "" "" True "" Nothing
