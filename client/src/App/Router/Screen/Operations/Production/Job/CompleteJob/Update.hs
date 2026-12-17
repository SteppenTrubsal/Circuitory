module App.Router.Screen.Operations.Production.Job.CompleteJob.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Production.Job.CompleteJob.Action
import           App.Router.Screen.Operations.Production.Job.CompleteJob.Props
import           App.Type

import           Miso.Effect                                                    (getProps)
import           Miso.State                                                     (get)


updateCompleteJob :: CompleteJobAct -> E CompleteJobProps Editor CompleteJobAct
updateCompleteJob (CompleteJobAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id CompleteJobAct action
