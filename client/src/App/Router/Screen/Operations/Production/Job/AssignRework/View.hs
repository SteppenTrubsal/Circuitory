module App.Router.Screen.Operations.Production.Job.AssignRework.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Production.Job.AssignRework.Action
import           App.Router.Screen.Operations.Production.Job.AssignRework.Props
import           App.Type

import           Miso.Types                                                      (vprops)


viewAssignRework :: Editor -> V AssignReworkProps Editor AssignReworkAct
viewAssignRework editor = vprops $ \props ->
  renderEditor (formSpec props) editor AssignReworkAct
