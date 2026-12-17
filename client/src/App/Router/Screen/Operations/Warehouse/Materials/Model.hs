{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Warehouse.Materials.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Warehouse           (IssueLine)


data MaterialsModel = MaterialsModel
  { _filters   :: Filters
  , _materials :: Remote [IssueLine]
  }
  deriving (Eq)
makeLenses ''MaterialsModel

initMaterialsModel :: MaterialsModel
initMaterialsModel = MaterialsModel initial Loading
