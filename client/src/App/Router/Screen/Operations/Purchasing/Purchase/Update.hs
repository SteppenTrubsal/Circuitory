{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Purchasing.Purchase.Update where

import           App.Router.Screen.Operations.Purchasing.Purchase.Action
import           App.Router.Screen.Operations.Purchasing.Purchase.Model
import           App.Router.Screen.Operations.Purchasing.Purchase.Props
import           App.Type
import           App.Utility

import           Control.Lens                                            ((.=))

import           Miso.Effect                                             (getProps, io)


updatePurchase :: PurchaseAct -> E PurchaseProps PurchaseModel PurchaseAct
updatePurchase Load = do
  number <- purchaseNumber <$> getProps
  purchase .= Loading
  io (Received <$> readApi ("/auth/sales/purchase/" <> str number))

updatePurchase (Received reply) = do
  handleAccess reply
  purchase .= either Failed Loaded reply
