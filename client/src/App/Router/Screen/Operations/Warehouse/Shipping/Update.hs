{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Shipping.Update where

import           App.Router.Screen.Operations.Warehouse.Shipping.Action
import           App.Router.Screen.Operations.Warehouse.Shipping.Model
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                           ((.=), (<%=))

import           Miso.Effect                                            (getProps, io, io_)


updateShipping :: ShippingAct -> E Page ShippingModel ShippingAct
updateShipping Init = do
  page <- getProps
  filters .= fromPage page
  updateShipping Load

updateShipping Load = do
  shipments .= Loading
  io (Received <$> readApi "/auth/warehouse/shipping")

updateShipping (Received reply) = do
  handleAccess reply
  shipments .= either Failed Loaded reply

updateShipping (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
