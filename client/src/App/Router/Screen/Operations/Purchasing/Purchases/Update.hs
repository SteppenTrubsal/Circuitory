{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Purchasing.Purchases.Update where

import           App.Router.Screen.Operations.Purchasing.Purchases.Action
import           App.Router.Screen.Operations.Purchasing.Purchases.Model
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                             ((.=), (<%=))

import           Miso.Effect                                              (getProps, io, io_)


updatePurchases :: PurchasesAct -> E Page PurchasesModel PurchasesAct
updatePurchases Init = do
  page <- getProps
  filters .= fromPage page
  updatePurchases Load

updatePurchases Load = do
  purchases .= Loading
  io (Received <$> readApi "/auth/sales/purchase")

updatePurchases (Received reply) = do
  handleAccess reply
  purchases .= either Failed Loaded reply

updatePurchases (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
