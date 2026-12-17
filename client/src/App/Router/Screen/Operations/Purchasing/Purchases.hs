module App.Router.Screen.Operations.Purchasing.Purchases (purchases) where

import           App.Router.Screen.Operations.Purchasing.Purchases.Action
import           App.Router.Screen.Operations.Purchasing.Purchases.Model  (PurchasesModel, initPurchasesModel)
import           App.Router.Screen.Operations.Purchasing.Purchases.Update (updatePurchases)
import           App.Router.Screen.Operations.Purchasing.Purchases.View   (viewPurchases)
import           App.Type

import           Miso.Types                                               (Component (..), component)


purchases :: C Page PurchasesModel PurchasesAct
purchases = (component initPurchasesModel updatePurchases viewPurchases)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
