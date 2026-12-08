{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types where

import           Db.Types.Clients
import           Db.Types.Employees
import           Db.Types.EmployeesRoles
import           Db.Types.Roles

import           Squeal.PostgreSQL

type DB = '["electronics" ::: Electronics]

type Electronics =
  '[ "clients"        ::: ClientTable
   , "employees"      ::: EmployeeTable
   , "roles"          ::: RoleTable
   , "employee_roles" ::: EmployeeRoleTable
   ]
