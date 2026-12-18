module Db.Types.Employees
  ( Employee (..)
  , EmployeeTable
  , EmployeeDetails (EmployeeDetails)
  , listEmployees
  , getEmployee
  , createEmployee
  , updateEmployee
  , setEmployeeActive
  ) where

import           Db.Types.Employees.Query
import           Db.Types.Employees.Scheme
import           Db.Types.Employees.Type
