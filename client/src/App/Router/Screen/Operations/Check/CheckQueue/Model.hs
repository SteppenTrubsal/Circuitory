{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Check.CheckQueue.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Production          (QueuedCheck)


data CheckQueueModel = CheckQueueModel
  { _filters      :: Filters
  , _queuedChecks :: Remote [QueuedCheck]
  }
  deriving (Eq)
makeLenses ''CheckQueueModel

initCheckQueueModel :: CheckQueueModel
initCheckQueueModel = CheckQueueModel initial Loading
