{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Acceptance.Update where

import           App.Router.Screen.Operations.Warehouse.Acceptance.Action
import           App.Router.Screen.Operations.Warehouse.Acceptance.Model
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                             ((.=), (<%=))

import           Miso.Effect                                              (getProps, io, io_)


updateAcceptance :: AcceptanceAct -> E Page AcceptanceModel AcceptanceAct
updateAcceptance Init = do
  page <- getProps
  filters .= fromPage page
  updateAcceptance Load

updateAcceptance Load = do
  pendingAcceptances .= Loading
  io (Received <$> readApi "/auth/warehouse/acceptance")

updateAcceptance (Received reply) = do
  handleAccess reply
  pendingAcceptances .= either Failed Loaded reply

updateAcceptance (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
