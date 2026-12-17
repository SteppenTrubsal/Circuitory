{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Admin.Staff.Employees.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens

import           Protocol
import           Protocol.Employee

data EmplsModel = EmplsModel
  { _filters   :: Filters
  , _employees :: Remote [DirectoryEntry Employee]
  }
  deriving (Eq)
makeLenses ''EmplsModel

initEmployeesModel :: EmplsModel
initEmployeesModel = EmplsModel initial Loading
