{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Warehouse.Stock.PartStock.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Warehouse           (ComponentStock)


data PartStockModel = PartStockModel
  { _filters    :: Filters
  , _components :: Remote [ComponentStock]
  }
  deriving (Eq)
makeLenses ''PartStockModel

initPartStockModel :: PartStockModel
initPartStockModel = PartStockModel initial Loading
