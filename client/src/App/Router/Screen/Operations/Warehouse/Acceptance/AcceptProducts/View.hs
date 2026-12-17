module App.Router.Screen.Operations.Warehouse.Acceptance.AcceptProducts.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Warehouse.Acceptance.AcceptProducts.Action
import           App.Router.Screen.Operations.Warehouse.Acceptance.AcceptProducts.Props
import           App.Type

import           Miso.Types                                                              (vprops)


viewAcceptProducts :: Editor -> V AcceptProductsProps Editor AcceptProductsAct
viewAcceptProducts editor = vprops $ \props ->
  renderEditor (formSpec props) editor AcceptProductsAct
