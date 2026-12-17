module App.Router.Screen.Operations.Production.Job.AssignRework.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Production.Job.AssignRework.Action
import           App.Router.Screen.Operations.Production.Job.AssignRework.Props
import           App.Type

import           Miso.Effect                                                     (getProps)
import           Miso.State                                                      (get)


updateAssignRework :: AssignReworkAct -> E AssignReworkProps Editor AssignReworkAct
updateAssignRework (AssignReworkAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id AssignReworkAct action
