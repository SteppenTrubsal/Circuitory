module App.Router.Screen.Operations.Sales.Order.SaleTerms.CancelOrder.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.CancelOrder.Action
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.CancelOrder.Props
import           App.Type

import           Miso.Types                                                            (vprops)


viewCancelOrder :: Editor -> V CancelOrderProps Editor CancelOrderAct
viewCancelOrder editor = vprops $ \props ->
  renderEditor (formSpec props) editor CancelOrderAct
