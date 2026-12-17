{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Assembly.Assignments.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Production          (AssignmentSummary)


data AssignmentsModel = AssignmentsModel
  { _filters     :: Filters
  , _assignments :: Remote [AssignmentSummary]
  }
  deriving (Eq)
makeLenses ''AssignmentsModel

initAssignmentsModel :: AssignmentsModel
initAssignmentsModel = AssignmentsModel initial Loading
