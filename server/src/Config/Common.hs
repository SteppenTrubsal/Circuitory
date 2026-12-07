{-# LANGUAGE TemplateHaskell #-}
module Config.Common where

import           Control.Lens

import           Data.Aeson.TH

data CommonConf = CommonConf
  { _port :: Int
  }
makeLenses ''CommonConf
$(deriveJSON defaultOptions {fieldLabelModifier = drop 1} ''CommonConf)
