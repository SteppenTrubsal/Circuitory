{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Admin.Staff.Employees.Update where

import           App.Router.Screen.Admin.Staff.Employees.Action
import           App.Router.Screen.Admin.Staff.Employees.Model
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens

import           Miso.Effect
import           Miso.State


updateEmpls :: EmplsAct -> E Page EmplsModel EmplsAct
updateEmpls Init = do
  page    <- getProps
  filters .= fromPage page
  updateEmpls Load
updateEmpls Load = do
  employees .= Loading
  io (Received <$> readApi "/auth/admin/employee")
updateEmpls (Received reply) = do
  handleAccess reply
  employees .= either Failed Loaded reply
updateEmpls (Filter act) = do
  mod' <- get
  let next = apply act (mod' ^. filters)
  filters .= next
  io_ (saveFilters next)
