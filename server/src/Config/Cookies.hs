{-# LANGUAGE TemplateHaskell #-}
module Config.Cookies where

import           Control.Lens

import           Data.Aeson.TH
import           Data.Time

data CookieConf = CookieConf
  { _maxAge      :: NominalDiffTime
  , _idleTimeout :: NominalDiffTime
  , _secureOnly  :: Bool
  , httpOnly     :: Bool
  }
makeLenses ''CookieConf
$(deriveJSON defaultOptions {fieldLabelModifier = drop 1} ''CookieConf)
