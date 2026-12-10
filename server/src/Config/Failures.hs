{-# LANGUAGE TemplateHaskell #-}
module Config.Failures where

import           Control.Lens

import           Data.Aeson.TH
import           Data.Time     (NominalDiffTime)


data FailuresConf = FailuresConf
  { _maxAttempts :: Int
  , _lockTime    :: NominalDiffTime
  }
makeLenses ''FailuresConf
$(deriveJSON defaultOptions {fieldLabelModifier = drop 1} ''FailuresConf)
