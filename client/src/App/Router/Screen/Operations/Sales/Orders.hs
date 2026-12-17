module App.Router.Screen.Operations.Sales.Orders (orders) where

import           App.Router.Screen.Operations.Sales.Orders.Action
import           App.Router.Screen.Operations.Sales.Orders.Model  (OrdersModel, initOrdersModel)
import           App.Router.Screen.Operations.Sales.Orders.Update (updateOrders)
import           App.Router.Screen.Operations.Sales.Orders.View   (viewOrders)
import           App.Type

import           Miso.Types                                       (Component (..), component)


orders :: C Page OrdersModel OrdersAct
orders = (component initOrdersModel updateOrders viewOrders)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
