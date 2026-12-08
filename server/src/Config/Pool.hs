{-# LANGUAGE TemplateHaskell #-}
module Config.Pool where

import           Control.Lens

import           Data.Aeson
import           Data.Aeson.TH

data PoolConf = PoolConf
  { _subPools :: Int
  , _keepOn   :: Int
  , _conns    :: Int
  }
makeLenses ''PoolConf
$(deriveJSON defaultOptions {fieldLabelModifier = drop 1} ''PoolConf)
