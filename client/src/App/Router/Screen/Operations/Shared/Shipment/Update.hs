module App.Router.Screen.Operations.Shared.Shipment.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Shared.Shipment.Action
import           App.Router.Screen.Operations.Shared.Shipment.Props
import           App.Type

import           Miso.Effect                                         (getProps)
import           Miso.State                                          (get)


updateShipment :: ShipmentAct -> E ShipmentProps Editor ShipmentAct
updateShipment (ShipmentAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id ShipmentAct action
