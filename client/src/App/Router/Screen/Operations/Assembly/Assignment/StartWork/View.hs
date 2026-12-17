module App.Router.Screen.Operations.Assembly.Assignment.StartWork.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Assembly.Assignment.StartWork.Action
import           App.Router.Screen.Operations.Assembly.Assignment.StartWork.Props
import           App.Type

import           Miso.Types                                                        (vprops)


viewStartWork :: Editor -> V StartWorkProps Editor StartWorkAct
viewStartWork editor = vprops $ \props ->
  renderEditor (formSpec props) editor StartWorkAct
