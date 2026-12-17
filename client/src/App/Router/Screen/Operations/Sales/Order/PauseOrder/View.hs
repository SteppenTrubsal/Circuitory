module App.Router.Screen.Operations.Sales.Order.PauseOrder.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Sales.Order.PauseOrder.Action
import           App.Router.Screen.Operations.Sales.Order.PauseOrder.Props
import           App.Type

import           Miso.Types                                                 (vprops)


viewPauseOrder :: Editor -> V PauseOrderProps Editor PauseOrderAct
viewPauseOrder editor = vprops $ \props ->
  renderEditor (formSpec props) editor PauseOrderAct
