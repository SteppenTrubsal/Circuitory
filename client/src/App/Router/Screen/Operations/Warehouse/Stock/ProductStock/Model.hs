{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Warehouse.Stock.ProductStock.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Warehouse           (ProductStock)


data ProductStockModel = ProductStockModel
  { _filters  :: Filters
  , _products :: Remote [ProductStock]
  }
  deriving (Eq)
makeLenses ''ProductStockModel

initProductStockModel :: ProductStockModel
initProductStockModel = ProductStockModel initial Loading
