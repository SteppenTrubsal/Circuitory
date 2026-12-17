module App.Router.Screen.Operations.Sales.Order (order) where

import           App.Router.Screen.Operations.Sales.Order.Action
import           App.Router.Screen.Operations.Sales.Order.Model  (OrderModel, initOrderModel)
import           App.Router.Screen.Operations.Sales.Order.Props
import           App.Router.Screen.Operations.Sales.Order.Update (updateOrder)
import           App.Router.Screen.Operations.Sales.Order.View   (viewOrder)
import           App.Type

import           Miso.Types                                      (Component (..), component)


order :: C OrderProps OrderModel OrderAct
order = (component initOrderModel updateOrder viewOrder)
  { mount = Just Load
  , onPropsChanged = Just (\_ _ -> Load)
  }
