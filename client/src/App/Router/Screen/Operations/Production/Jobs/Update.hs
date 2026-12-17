{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Production.Jobs.Update where

import           App.Router.Screen.Operations.Production.Jobs.Action
import           App.Router.Screen.Operations.Production.Jobs.Model
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                        ((.=), (<%=))

import           Miso.Effect                                         (getProps, io, io_)


updateJobs :: JobsAct -> E Page JobsModel JobsAct
updateJobs Init = do
  page <- getProps
  filters .= fromPage page
  updateJobs Load

updateJobs Load = do
  jobs .= Loading
  io (Received <$> readApi "/auth/leader/job")

updateJobs (Received reply) = do
  handleAccess reply
  jobs .= either Failed Loaded reply

updateJobs (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
