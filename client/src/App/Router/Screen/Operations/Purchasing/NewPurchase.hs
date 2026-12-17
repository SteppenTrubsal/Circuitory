module App.Router.Screen.Operations.Purchasing.NewPurchase (newPurchase) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Purchasing.NewPurchase.Action
import           App.Router.Screen.Operations.Purchasing.NewPurchase.Props  (NewPurchaseProps)
import           App.Router.Screen.Operations.Purchasing.NewPurchase.Update (updateNewPurchase)
import           App.Router.Screen.Operations.Purchasing.NewPurchase.View   (viewNewPurchase)
import           App.Type

import           Miso                                                       (checkMail)
import           Miso.Types                                                 (Component (..), component)


newPurchase :: C NewPurchaseProps Editor NewPurchaseAct
newPurchase = (component emptyEditor updateNewPurchase viewNewPurchase)
  { mount = Just (NewPurchaseAct Open)
  , onPropsChanged = Just (\_ _ -> (NewPurchaseAct Open))
  , mailbox = checkMail Added (const NothingAdded)
  }
