module App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Norms (norms) where

import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Norms.Action
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Norms.Model  (NormsModel, initNormsModel)
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Norms.Update (updateNorms)
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Norms.View   (viewNorms)
import           App.Type

import           Miso.Types                                                                (Component (..), component)


norms :: C BomAddress NormsModel NormsAct
norms = (component initNormsModel updateNorms viewNorms)
  { mount = Just Load
  , onPropsChanged = Just (\_ _ -> Load)
  }
