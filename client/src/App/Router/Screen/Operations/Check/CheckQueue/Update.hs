{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Check.CheckQueue.Update where

import           App.Router.Screen.Operations.Check.CheckQueue.Action
import           App.Router.Screen.Operations.Check.CheckQueue.Model
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                         ((.=), (<%=))

import           Miso.Effect                                          (getProps, io, io_)


updateCheckQueue :: CheckQueueAct -> E Page CheckQueueModel CheckQueueAct
updateCheckQueue Init = do
  page <- getProps
  filters .= fromPage page
  updateCheckQueue Load

updateCheckQueue Load = do
  queuedChecks .= Loading
  io (Received <$> readApi "/auth/quality/queue")

updateCheckQueue (Received reply) = do
  handleAccess reply
  queuedChecks .= either Failed Loaded reply

updateCheckQueue (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
