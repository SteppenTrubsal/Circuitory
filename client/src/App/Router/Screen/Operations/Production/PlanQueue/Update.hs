{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Production.PlanQueue.Update where

import           App.Router.Screen.Operations.Production.PlanQueue.Action
import           App.Router.Screen.Operations.Production.PlanQueue.Model
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                             ((.=), (<%=))

import           Miso.Effect                                              (getProps, io, io_)


updatePlanQueue :: PlanQueueAct -> E Page PlanQueueModel PlanQueueAct
updatePlanQueue Init = do
  page <- getProps
  filters .= fromPage page
  updatePlanQueue Load

updatePlanQueue Load = do
  planningQueue .= Loading
  io (Received <$> readApi "/auth/leader/order")

updatePlanQueue (Received reply) = do
  handleAccess reply
  planningQueue .= either Failed Loaded reply

updatePlanQueue (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
