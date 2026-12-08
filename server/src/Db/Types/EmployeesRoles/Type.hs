{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.EmployeesRoles.Type where

import           Db.Types.Common
import           Db.Types.Employees.Type
import           Db.Types.Roles.Type

import           GHC.Generics

import qualified Generics.SOP            as SOP


data EmployeeRole = EmployeeRole
  { id          :: Id EmployeeRole
  , employee_id :: Id Employee
  , role_id     :: Id Role
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
