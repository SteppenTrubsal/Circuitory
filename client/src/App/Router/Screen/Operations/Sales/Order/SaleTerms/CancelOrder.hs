module App.Router.Screen.Operations.Sales.Order.SaleTerms.CancelOrder (cancelOrder) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.CancelOrder.Action
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.CancelOrder.Props  (CancelOrderProps)
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.CancelOrder.Update (updateCancelOrder)
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.CancelOrder.View   (viewCancelOrder)
import           App.Type

import           Miso.Types                                                            (component)


cancelOrder :: C CancelOrderProps Editor CancelOrderAct
cancelOrder = component emptyEditor updateCancelOrder viewCancelOrder
