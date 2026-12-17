{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Admin.Staff.Employee.Update where

import           App.Router.Screen.Admin.Staff.Employee.Action
import           App.Router.Screen.Admin.Staff.Employee.Model
import           App.Type
import           App.Utility

import           Control.Lens

import           Data.Text                                     (Text)

import           Miso.Effect

updateEmployee :: EmplAct -> E Text EmplModel EmplAct
updateEmployee Load = do
  key      <- getProps
  employee .= Loading
  io $ Received <$> readApi
    ("/auth/admin/employee/" <> encodeParam key)

updateEmployee (Received reply) = do
  handleAccess reply
  employee .= either Failed Loaded reply
