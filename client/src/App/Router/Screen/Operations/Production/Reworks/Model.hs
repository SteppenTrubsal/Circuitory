{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Production.Reworks.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Production          (ReworkSummary)


data ReworksModel = ReworksModel
  { _filters :: Filters
  , _reworks :: Remote [ReworkSummary]
  }
  deriving (Eq)
makeLenses ''ReworksModel

initReworksModel :: ReworksModel
initReworksModel = ReworksModel initial Loading
