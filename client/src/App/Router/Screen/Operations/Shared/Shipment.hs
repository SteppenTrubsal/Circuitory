module App.Router.Screen.Operations.Shared.Shipment (shipment) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Shared.Shipment.Action
import           App.Router.Screen.Operations.Shared.Shipment.Props  (ShipmentProps)
import           App.Router.Screen.Operations.Shared.Shipment.Update (updateShipment)
import           App.Router.Screen.Operations.Shared.Shipment.View   (viewShipment)
import           App.Type

import           Miso.Types                                          (component)


shipment :: C ShipmentProps Editor ShipmentAct
shipment = component emptyEditor updateShipment viewShipment
