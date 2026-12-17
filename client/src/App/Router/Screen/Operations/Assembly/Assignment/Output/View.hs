module App.Router.Screen.Operations.Assembly.Assignment.Output.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Assembly.Assignment.Output.Action
import           App.Router.Screen.Operations.Assembly.Assignment.Output.Props
import           App.Type

import           Miso.Types                                                     (vprops)


viewOutput :: Editor -> V OutputProps Editor OutputAct
viewOutput editor = vprops $ \props ->
  renderEditor (formSpec props) editor OutputAct
