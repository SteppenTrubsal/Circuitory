module App.Router.Screen.Operations.Production.Job.CompleteJob.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Production.Job.CompleteJob.Action
import           App.Router.Screen.Operations.Production.Job.CompleteJob.Props
import           App.Type

import           Miso.Types                                                     (vprops)


viewCompleteJob :: Editor -> V CompleteJobProps Editor CompleteJobAct
viewCompleteJob editor = vprops $ \props ->
  renderEditor (formSpec props) editor CompleteJobAct
