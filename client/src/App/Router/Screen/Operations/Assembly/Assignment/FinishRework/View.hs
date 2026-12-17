module App.Router.Screen.Operations.Assembly.Assignment.FinishRework.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Assembly.Assignment.FinishRework.Action
import           App.Router.Screen.Operations.Assembly.Assignment.FinishRework.Props
import           App.Type

import           Miso.Types                                                           (vprops)


viewFinishRework :: Editor -> V FinishReworkProps Editor FinishReworkAct
viewFinishRework editor = vprops $ \props ->
  renderEditor (formSpec props) editor FinishReworkAct
