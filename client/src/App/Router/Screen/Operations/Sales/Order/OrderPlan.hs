module App.Router.Screen.Operations.Sales.Order.OrderPlan (orderPlan) where

import           App.Router.Screen.Operations.Sales.Order.OrderPlan.Action
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.Model  (OrderPlanModel, initOrderPlanModel)
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.Update (updateOrderPlan)
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.View   (viewOrderPlan)
import           App.Router.Screen.Operations.Sales.Order.Props
import           App.Type

import           Miso.Types                                                (Component (..), component)


orderPlan :: C OrderSectionProps OrderPlanModel OrderPlanAct
orderPlan = (component initOrderPlanModel updateOrderPlan viewOrderPlan)
  { mount = Just Load
  , onPropsChanged = Just (\_ _ -> Load)
  }
