{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Warehouse.Shipping.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Warehouse           (Shipment)


data ShippingModel = ShippingModel
  { _filters   :: Filters
  , _shipments :: Remote [Shipment]
  }
  deriving (Eq)
makeLenses ''ShippingModel

initShippingModel :: ShippingModel
initShippingModel = ShippingModel initial Loading
