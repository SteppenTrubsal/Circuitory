module App.Router.Screen.Operations.Production.Job.PauseJob.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Production.Job.PauseJob.Action
import           App.Router.Screen.Operations.Production.Job.PauseJob.Props
import           App.Type

import           Miso.Types                                                  (vprops)


viewPauseJob :: Editor -> V PauseJobProps Editor PauseJobAct
viewPauseJob editor = vprops $ \props ->
  renderEditor (formSpec props) editor PauseJobAct
