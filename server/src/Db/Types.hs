{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types where

import           Db.Types.Clients.Scheme
import           Db.Types.Employees.Scheme
import           Db.Types.EmployeesRoles.Scheme
import           Db.Types.Roles.Scheme
import           Db.Types.UserAccounts.Scheme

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
