module App.Router.Screen.Operations.Purchasing.Purchase.CancelPurchase.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Purchasing.Purchase.CancelPurchase.Action
import           App.Router.Screen.Operations.Purchasing.Purchase.CancelPurchase.Props
import           App.Type

import           Miso.Types                                                             (vprops)


viewCancelPurchase :: Editor -> V CancelPurchaseProps Editor CancelPurchaseAct
viewCancelPurchase editor = vprops $ \props ->
  renderEditor (formSpec props) editor CancelPurchaseAct
