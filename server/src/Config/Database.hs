{-# LANGUAGE TemplateHaskell #-}
module Config.Database where

import           Control.Lens

import           Data.Aeson
import           Data.Aeson.TH

data DbConf = DbConf
  { _dbHost     :: String
  , _dbPort     :: Int
  , _dbName     :: String
  , _dbUser     :: String
  , _dbPassword :: String
  }
makeLenses ''DbConf
$(deriveJSON defaultOptions {fieldLabelModifier = camelTo2 '_' . drop 3} ''DbConf)
