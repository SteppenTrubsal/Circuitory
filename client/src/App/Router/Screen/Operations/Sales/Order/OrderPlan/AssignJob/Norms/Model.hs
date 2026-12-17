{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Norms.Model where

import           App.Type

import           Control.Lens        (makeLenses)

import           Protocol.Production (SupplyNorm)


newtype NormsModel = NormsModel
  { _norms :: Remote [SupplyNorm]
  }
  deriving (Eq)
makeLenses ''NormsModel

initNormsModel :: NormsModel
initNormsModel = NormsModel Loading
