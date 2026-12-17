{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Stock.PartStock.Update where

import           App.Router.Screen.Operations.Warehouse.Stock.PartStock.Action
import           App.Router.Screen.Operations.Warehouse.Stock.PartStock.Model
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                                  ((.=), (<%=))

import           Miso.Effect                                                   (getProps, io, io_)


updatePartStock :: PartStockAct -> E Page PartStockModel PartStockAct
updatePartStock Init = do
  page <- getProps
  filters .= fromPage page
  updatePartStock Load

updatePartStock Load = do
  components .= Loading
  io (Received <$> readApi "/auth/warehouse/stock?type=components")

updatePartStock (Received reply) = do
  handleAccess reply
  components .= either Failed Loaded reply

updatePartStock (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
