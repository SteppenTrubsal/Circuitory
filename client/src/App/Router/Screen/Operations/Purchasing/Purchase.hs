module App.Router.Screen.Operations.Purchasing.Purchase (purchase) where

import           App.Router.Screen.Operations.Purchasing.Purchase.Action
import           App.Router.Screen.Operations.Purchasing.Purchase.Model  (PurchaseModel, initPurchaseModel)
import           App.Router.Screen.Operations.Purchasing.Purchase.Props
import           App.Router.Screen.Operations.Purchasing.Purchase.Update (updatePurchase)
import           App.Router.Screen.Operations.Purchasing.Purchase.View   (viewPurchase)
import           App.Type

import           Miso.Types                                              (Component (..), component)


purchase :: C PurchaseProps PurchaseModel PurchaseAct
purchase = (component initPurchaseModel updatePurchase viewPurchase)
  { mount = Just Load
  , onPropsChanged = Just (\_ _ -> Load)
  }
