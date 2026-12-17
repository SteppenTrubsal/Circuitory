{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Production.Job.Model where

import           App.Type

import           Control.Lens        (makeLenses)

import           Protocol.Production (Job)


newtype JobModel
  = JobModel { _job :: Remote Job }
  deriving (Eq)
makeLenses ''JobModel

initJobModel :: JobModel
initJobModel = JobModel Loading
