{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Check.CheckTarget.Model where

import           App.Type

import           Control.Lens        (makeLenses)

import           Protocol.Production (CheckTarget)


newtype CheckTargetModel = CheckTargetModel
  { _checkTarget :: Remote CheckTarget
  }
  deriving (Eq)
makeLenses ''CheckTargetModel

initCheckTargetModel :: CheckTargetModel
initCheckTargetModel = CheckTargetModel Loading
