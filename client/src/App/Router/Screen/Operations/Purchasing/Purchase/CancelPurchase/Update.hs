module App.Router.Screen.Operations.Purchasing.Purchase.CancelPurchase.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Purchasing.Purchase.CancelPurchase.Action
import           App.Router.Screen.Operations.Purchasing.Purchase.CancelPurchase.Props
import           App.Type

import           Miso.Effect                                                            (getProps)
import           Miso.State                                                             (get)


updateCancelPurchase :: CancelPurchaseAct -> E CancelPurchaseProps Editor CancelPurchaseAct
updateCancelPurchase (CancelPurchaseAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id CancelPurchaseAct action
