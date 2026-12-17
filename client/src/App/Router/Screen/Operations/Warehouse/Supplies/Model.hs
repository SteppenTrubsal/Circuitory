{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Warehouse.Supplies.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Warehouse           (Supply)


data SuppliesModel = SuppliesModel
  { _filters  :: Filters
  , _supplies :: Remote [Supply]
  }
  deriving (Eq)
makeLenses ''SuppliesModel

initSuppliesModel :: SuppliesModel
initSuppliesModel = SuppliesModel initial Loading
