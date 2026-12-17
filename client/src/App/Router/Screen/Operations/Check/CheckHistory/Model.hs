{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Check.CheckHistory.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Production          (CheckHistoryEntry)


data CheckHistoryModel = CheckHistoryModel
  { _filters :: Filters
  , _checks  :: Remote [CheckHistoryEntry]
  }
  deriving (Eq)
makeLenses ''CheckHistoryModel

initCheckHistoryModel :: CheckHistoryModel
initCheckHistoryModel = CheckHistoryModel initial Loading
