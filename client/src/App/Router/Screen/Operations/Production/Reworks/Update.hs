{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Production.Reworks.Update where

import           App.Router.Screen.Operations.Production.Reworks.Action
import           App.Router.Screen.Operations.Production.Reworks.Model
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                           ((.=), (<%=))

import           Miso.Effect                                            (getProps, io, io_)


updateReworks :: ReworksAct -> E Page ReworksModel ReworksAct
updateReworks Init = do
  page <- getProps
  filters .= fromPage page
  updateReworks Load

updateReworks Load = do
  reworks .= Loading
  io (Received <$> readApi "/auth/leader/rework")

updateReworks (Received reply) = do
  handleAccess reply
  reworks .= either Failed Loaded reply

updateReworks (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
