{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Admin.Staff.Employee.Model where

import           App.Type

import           Control.Lens

import           Protocol.Employee

newtype EmplModel
  = EmplModel { _employee :: Remote Employee }
  deriving (Eq)
makeLenses ''EmplModel

initEmployee :: EmplModel
initEmployee = EmplModel Loading
