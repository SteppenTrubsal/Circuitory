module App.Router.Screen.Operations.Shared.Receive.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Shared.Receive.Action
import           App.Router.Screen.Operations.Shared.Receive.Props
import           App.Type

import           Miso.Types                                         (vprops)


viewReceive :: Editor -> V ReceiveProps Editor ReceiveAct
viewReceive editor = vprops $ \props ->
  renderEditor (formSpec props) editor ReceiveAct
