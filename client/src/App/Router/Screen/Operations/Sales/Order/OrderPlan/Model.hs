{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Sales.Order.OrderPlan.Model where

import           App.Type

import           Control.Lens        (makeLenses)

import           Protocol.Production (PlanningPosition)


newtype OrderPlanModel = OrderPlanModel
  { _positions :: Remote [PlanningPosition]
  }
  deriving (Eq)
makeLenses ''OrderPlanModel

initOrderPlanModel :: OrderPlanModel
initOrderPlanModel = OrderPlanModel Loading
