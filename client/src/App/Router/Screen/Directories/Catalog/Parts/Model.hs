{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Directories.Catalog.Parts.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Catalog


data PartsModel = PartsModel
  { _filters :: Filters
  , _parts   :: Remote [Part]
  }
  deriving (Eq)
makeLenses ''PartsModel

initPartsModel :: PartsModel
initPartsModel = PartsModel initial Loading
