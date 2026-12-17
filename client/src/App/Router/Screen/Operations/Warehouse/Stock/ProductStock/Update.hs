{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Stock.ProductStock.Update where

import           App.Router.Screen.Operations.Warehouse.Stock.ProductStock.Action
import           App.Router.Screen.Operations.Warehouse.Stock.ProductStock.Model
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                                     ((.=), (<%=))

import           Miso.Effect                                                      (getProps, io, io_)


updateProductStock :: ProductStockAct -> E Page ProductStockModel ProductStockAct
updateProductStock Init = do
  page <- getProps
  filters .= fromPage page
  updateProductStock Load

updateProductStock Load = do
  products .= Loading
  io (Received <$> readApi "/auth/warehouse/stock?type=products")

updateProductStock (Received reply) = do
  handleAccess reply
  products .= either Failed Loaded reply

updateProductStock (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
