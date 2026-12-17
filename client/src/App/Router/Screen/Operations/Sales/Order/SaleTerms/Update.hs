{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.Order.SaleTerms.Update where

import           App.Router.Screen.Operations.Sales.Order.Props
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.Action
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.Model
import           App.Type
import           App.Utility

import           Control.Lens                                              ((.=))

import           Miso.Effect                                               (getProps, io)


updateSaleTerms :: SaleTermsAct -> E OrderSectionProps SaleTermsModel SaleTermsAct
updateSaleTerms Load = do
  number <- sectionNumber <$> getProps
  terms .= Loading
  io (Received <$> readApi ("/auth/sales/order/" <> str number))

updateSaleTerms (Received reply) = do
  handleAccess reply
  terms .= either Failed Loaded reply
