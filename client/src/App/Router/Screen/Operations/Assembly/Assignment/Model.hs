{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Assembly.Assignment.Model where

import           App.Type

import           Control.Lens        (makeLenses)

import           Protocol.Production (Assignment)


newtype AssignmentModel
  = AssignmentModel { _assignment :: Remote Assignment }
  deriving (Eq)
makeLenses ''AssignmentModel

initAssignmentModel :: AssignmentModel
initAssignmentModel = AssignmentModel Loading
