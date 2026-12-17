module App.Router.Screen.Operations.Warehouse.Materials.ReturnParts.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Warehouse.Materials.ReturnParts.Action
import           App.Router.Screen.Operations.Warehouse.Materials.ReturnParts.Props
import           App.Type

import           Miso.Types                                                          (vprops)


viewReturnParts :: Editor -> V ReturnPartsProps Editor ReturnPartsAct
viewReturnParts editor = vprops $ \props ->
  renderEditor (formSpec props) editor ReturnPartsAct
