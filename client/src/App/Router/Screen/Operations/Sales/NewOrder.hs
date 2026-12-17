module App.Router.Screen.Operations.Sales.NewOrder (newOrder) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Sales.NewOrder.Action
import           App.Router.Screen.Operations.Sales.NewOrder.Props  (NewOrderProps)
import           App.Router.Screen.Operations.Sales.NewOrder.Update (updateNewOrder)
import           App.Router.Screen.Operations.Sales.NewOrder.View   (viewNewOrder)
import           App.Type

import           Miso                                               (checkMail)
import           Miso.Types                                         (Component (..), component)


newOrder :: C NewOrderProps Editor NewOrderAct
newOrder = (component emptyEditor updateNewOrder viewNewOrder)
  { mount = Just (NewOrderAct Open)
  , mailbox = checkMail Added (const NothingAdded)
  }
