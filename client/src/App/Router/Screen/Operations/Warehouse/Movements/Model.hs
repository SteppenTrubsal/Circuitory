{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Warehouse.Movements.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Warehouse           (Movement)


data MovementsModel = MovementsModel
  { _filters   :: Filters
  , _movements :: Remote [Movement]
  }
  deriving (Eq)
makeLenses ''MovementsModel

initMovementsModel :: MovementsModel
initMovementsModel = MovementsModel initial Loading
