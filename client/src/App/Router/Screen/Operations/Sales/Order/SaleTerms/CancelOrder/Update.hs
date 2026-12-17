module App.Router.Screen.Operations.Sales.Order.SaleTerms.CancelOrder.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.CancelOrder.Action
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.CancelOrder.Props
import           App.Type

import           Miso.Effect                                                           (getProps)
import           Miso.State                                                            (get)


updateCancelOrder :: CancelOrderAct -> E CancelOrderProps Editor CancelOrderAct
updateCancelOrder (CancelOrderAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id CancelOrderAct action
