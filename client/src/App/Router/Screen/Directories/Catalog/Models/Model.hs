{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Directories.Catalog.Models.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Catalog


data ModelsModel = ModelsModel
  { _filters :: Filters
  , _models  :: Remote [DeviceSummary]
  }
  deriving (Eq)
makeLenses ''ModelsModel

initModelsModel :: ModelsModel
initModelsModel = ModelsModel initial Loading
