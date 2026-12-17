{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.Orders.Update where

import           App.Router.Screen.Operations.Sales.Orders.Action
import           App.Router.Screen.Operations.Sales.Orders.Model
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                     ((.=), (<%=))

import           Miso.Effect                                      (getProps, io, io_)


updateOrders :: OrdersAct -> E Page OrdersModel OrdersAct
updateOrders Init = do
  page <- getProps
  filters .= fromPage page
  updateOrders Load

updateOrders Load = do
  orders .= Loading
  io (Received <$> readApi "/auth/order")

updateOrders (Received reply) = do
  handleAccess reply
  orders .= either Failed Loaded reply

updateOrders (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
