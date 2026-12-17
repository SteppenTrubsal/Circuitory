module App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Norms.Action where

import           App.Type

import           Protocol.Production (SupplyNorm)


data NormsAct
  = Load
  | Received (Result [SupplyNorm])
