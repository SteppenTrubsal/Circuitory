{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Production.Jobs.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Production          (JobSummary)


data JobsModel = JobsModel
  { _filters :: Filters
  , _jobs    :: Remote [JobSummary]
  }
  deriving (Eq)
makeLenses ''JobsModel

initJobsModel :: JobsModel
initJobsModel = JobsModel initial Loading
