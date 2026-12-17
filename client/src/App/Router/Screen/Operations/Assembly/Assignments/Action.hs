module App.Router.Screen.Operations.Assembly.Assignments.Action where

import           App.Router.Screen.Table.Type (FilterAction)
import           App.Type

import           Protocol.Production          (AssignmentSummary)


data AssignmentsAct
  = Init
  | Load
  | Received (Result [AssignmentSummary])
  | Filter FilterAction
