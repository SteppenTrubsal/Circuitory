module App.Router.Screen.Operations.Warehouse.Materials.Issue.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Warehouse.Materials.Issue.Action
import           App.Router.Screen.Operations.Warehouse.Materials.Issue.Props
import           App.Type

import           Miso.Effect                                                   (getProps)
import           Miso.State                                                    (get)


updateIssue :: IssueAct -> E IssueProps Editor IssueAct
updateIssue (IssueAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id IssueAct action
