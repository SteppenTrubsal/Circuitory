module App.Router.Screen.Operations.Production.Job.ResumeJob.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Production.Job.ResumeJob.Action
import           App.Router.Screen.Operations.Production.Job.ResumeJob.Props
import           App.Type

import           Miso.Effect                                                  (getProps)
import           Miso.State                                                   (get)


updateResumeJob :: ResumeJobAct -> E ResumeJobProps Editor ResumeJobAct
updateResumeJob (ResumeJobAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id ResumeJobAct action
