{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Check.CheckHistory.Update where

import           App.Router.Screen.Operations.Check.CheckHistory.Action
import           App.Router.Screen.Operations.Check.CheckHistory.Model
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                           ((.=), (<%=))

import           Miso.Effect                                            (getProps, io, io_)


updateCheckHistory :: CheckHistoryAct -> E Page CheckHistoryModel CheckHistoryAct
updateCheckHistory Init = do
  page <- getProps
  filters .= fromPage page
  updateCheckHistory Load

updateCheckHistory Load = do
  checks .= Loading
  io (Received <$> readApi "/auth/quality/check")

updateCheckHistory (Received reply) = do
  handleAccess reply
  checks .= either Failed Loaded reply

updateCheckHistory (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
