{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Supplies.Update where

import           App.Router.Screen.Operations.Warehouse.Supplies.Action
import           App.Router.Screen.Operations.Warehouse.Supplies.Model
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                           ((.=), (<%=))

import           Miso.Effect                                            (getProps, io, io_)


updateSupplies :: SuppliesAct -> E Page SuppliesModel SuppliesAct
updateSupplies Init = do
  page <- getProps
  filters .= fromPage page
  updateSupplies Load

updateSupplies Load = do
  supplies .= Loading
  io (Received <$> readApi "/auth/warehouse/supplies")

updateSupplies (Received reply) = do
  handleAccess reply
  supplies .= either Failed Loaded reply

updateSupplies (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
