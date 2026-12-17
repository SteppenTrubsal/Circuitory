module App.Router.Screen.Operations.Shared.Shipment.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Shared.Shipment.Action
import           App.Router.Screen.Operations.Shared.Shipment.Props
import           App.Type

import           Miso.Types                                          (vprops)


viewShipment :: Editor -> V ShipmentProps Editor ShipmentAct
viewShipment editor = vprops $ \props ->
  renderEditor (formSpec props) editor ShipmentAct
