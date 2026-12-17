module App.Router.Screen.Operations.Production.Job.PauseJob.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Production.Job.PauseJob.Action
import           App.Router.Screen.Operations.Production.Job.PauseJob.Props
import           App.Type

import           Miso.Effect                                                 (getProps)
import           Miso.State                                                  (get)


updatePauseJob :: PauseJobAct -> E PauseJobProps Editor PauseJobAct
updatePauseJob (PauseJobAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id PauseJobAct action
