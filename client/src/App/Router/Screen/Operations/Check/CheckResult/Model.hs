{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Check.CheckResult.Model where

import           App.Type

import           Control.Lens        (makeLenses)

import           Protocol.Production (CheckReport)


newtype CheckResultModel = CheckResultModel
  { _report :: Remote CheckReport
  }
  deriving (Eq)
makeLenses ''CheckResultModel

initCheckResultModel :: CheckResultModel
initCheckResultModel = CheckResultModel Loading
