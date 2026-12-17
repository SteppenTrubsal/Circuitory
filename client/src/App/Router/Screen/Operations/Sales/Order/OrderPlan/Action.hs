module App.Router.Screen.Operations.Sales.Order.OrderPlan.Action where

import           App.Type

import           Protocol.Production (PlanningPosition)


data OrderPlanAct
  = Load
  | Received (Result [PlanningPosition])
