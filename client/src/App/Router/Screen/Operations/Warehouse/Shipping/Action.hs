module App.Router.Screen.Operations.Warehouse.Shipping.Action where

import           App.Router.Screen.Table.Type (FilterAction)
import           App.Type

import           Protocol.Warehouse           (Shipment)


data ShippingAct
  = Init
  | Load
  | Received (Result [Shipment])
  | Filter FilterAction
