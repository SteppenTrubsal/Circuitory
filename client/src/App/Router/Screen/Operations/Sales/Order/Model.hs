{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Sales.Order.Model where

import           App.Type

import           Control.Lens   (makeLenses)

import           Protocol.Sales (Order)


newtype OrderModel = OrderModel
  { _order :: Remote Order
  }
  deriving (Eq)
makeLenses ''OrderModel

initOrderModel :: OrderModel
initOrderModel = OrderModel Loading
