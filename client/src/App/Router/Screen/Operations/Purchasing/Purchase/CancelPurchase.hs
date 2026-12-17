module App.Router.Screen.Operations.Purchasing.Purchase.CancelPurchase (cancelPurchase) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Purchasing.Purchase.CancelPurchase.Action
import           App.Router.Screen.Operations.Purchasing.Purchase.CancelPurchase.Props  (CancelPurchaseProps)
import           App.Router.Screen.Operations.Purchasing.Purchase.CancelPurchase.Update (updateCancelPurchase)
import           App.Router.Screen.Operations.Purchasing.Purchase.CancelPurchase.View   (viewCancelPurchase)
import           App.Type

import           Miso.Types                                                             (component)


cancelPurchase :: C CancelPurchaseProps Editor CancelPurchaseAct
cancelPurchase = component emptyEditor updateCancelPurchase viewCancelPurchase
