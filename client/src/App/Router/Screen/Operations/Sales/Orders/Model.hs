{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Sales.Orders.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Sales               (OrderSummary)


data OrdersModel = OrdersModel
  { _filters :: Filters
  , _orders  :: Remote [OrderSummary]
  }
  deriving (Eq)
makeLenses ''OrdersModel

initOrdersModel :: OrdersModel
initOrdersModel = OrdersModel initial Loading
