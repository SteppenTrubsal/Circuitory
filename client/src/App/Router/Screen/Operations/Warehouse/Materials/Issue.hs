module App.Router.Screen.Operations.Warehouse.Materials.Issue (issue) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Warehouse.Materials.Issue.Action
import           App.Router.Screen.Operations.Warehouse.Materials.Issue.Props  (IssueProps)
import           App.Router.Screen.Operations.Warehouse.Materials.Issue.Update (updateIssue)
import           App.Router.Screen.Operations.Warehouse.Materials.Issue.View   (viewIssue)
import           App.Type

import           Miso.Types                                                    (component)


issue :: C IssueProps Editor IssueAct
issue = component emptyEditor updateIssue viewIssue
