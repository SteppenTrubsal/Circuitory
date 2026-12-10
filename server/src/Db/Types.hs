{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types where

import           Db.Types.Clients
import           Db.Types.Employees
import           Db.Types.EmployeesRoles
import           Db.Types.Roles
import           Db.Types.UserAccounts

import           Squeal.PostgreSQL

type DB = '["electronics" ::: Electronics]

type Electronics =
  '[ -- Персонал и доступ
     "employees"               ::: EmployeeTable
   , "roles"                   ::: RoleTable
   , "employee_roles"          ::: EmployeeRoleTable
   , "user_accounts"           ::: UserAccountTable
      -- Справочники
   , "clients"                 ::: ClientTable
   ]
