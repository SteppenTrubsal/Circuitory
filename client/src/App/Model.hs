{-# LANGUAGE TemplateHaskell #-}
module App.Model where

import           Control.Lens

data AppModel = AppModel
  { _m :: Int
  }
  deriving (Eq)
makeLenses ''AppModel

initAppModel :: Int -> AppModel
initAppModel = AppModel
