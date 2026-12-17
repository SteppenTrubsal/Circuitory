{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Production.PlanQueue.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Production          (Planning)


data PlanQueueModel = PlanQueueModel
  { _filters       :: Filters
  , _planningQueue :: Remote [Planning]
  }
  deriving (Eq)
makeLenses ''PlanQueueModel

initPlanQueueModel :: PlanQueueModel
initPlanQueueModel = PlanQueueModel initial Loading
