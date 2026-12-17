module App.Router.Screen.Operations.Warehouse.Materials.ReturnParts.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Warehouse.Materials.ReturnParts.Action
import           App.Router.Screen.Operations.Warehouse.Materials.ReturnParts.Props
import           App.Type

import           Miso.Effect                                                         (getProps)
import           Miso.State                                                          (get)


updateReturnParts :: ReturnPartsAct -> E ReturnPartsProps Editor ReturnPartsAct
updateReturnParts (ReturnPartsAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id ReturnPartsAct action
