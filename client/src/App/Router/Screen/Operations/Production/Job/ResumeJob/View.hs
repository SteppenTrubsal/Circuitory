module App.Router.Screen.Operations.Production.Job.ResumeJob.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Production.Job.ResumeJob.Action
import           App.Router.Screen.Operations.Production.Job.ResumeJob.Props
import           App.Type

import           Miso.Types                                                   (vprops)


viewResumeJob :: Editor -> V ResumeJobProps Editor ResumeJobAct
viewResumeJob editor = vprops $ \props ->
  renderEditor (formSpec props) editor ResumeJobAct
