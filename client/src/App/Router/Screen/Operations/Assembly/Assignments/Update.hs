{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Assembly.Assignments.Update where

import           App.Router.Screen.Operations.Assembly.Assignments.Action
import           App.Router.Screen.Operations.Assembly.Assignments.Model
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                             ((.=), (<%=))

import           Miso.Effect                                              (getProps, io, io_)


updateAssignments :: AssignmentsAct -> E Page AssignmentsModel AssignmentsAct
updateAssignments Init = do
  page <- getProps
  filters .= fromPage page
  updateAssignments Load

updateAssignments Load = do
  assignments .= Loading
  io (Received <$> readApi "/auth/assembler/assignment")

updateAssignments (Received reply) = do
  handleAccess reply
  assignments .= either Failed Loaded reply

updateAssignments (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
