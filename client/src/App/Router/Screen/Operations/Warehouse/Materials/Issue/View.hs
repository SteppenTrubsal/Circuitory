module App.Router.Screen.Operations.Warehouse.Materials.Issue.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Warehouse.Materials.Issue.Action
import           App.Router.Screen.Operations.Warehouse.Materials.Issue.Props
import           App.Type

import           Miso.Types                                                    (vprops)


viewIssue :: Editor -> V IssueProps Editor IssueAct
viewIssue editor = vprops $ \props ->
  renderEditor (formSpec props) editor IssueAct
