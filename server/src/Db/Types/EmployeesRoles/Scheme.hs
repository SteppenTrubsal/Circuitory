{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.EmployeesRoles.Scheme where

import           Db.Types.Common

import           Squeal.PostgreSQL

type EmployeeRoleTable = 'Table
  ( '[ "employee_roles_pkey"             ::: 'PrimaryKey '["employee_id", "role_id"]
     , "employee_roles_employee_id_fkey" ::: Ref "employee_id" "employees"
     , "employee_roles_role_id_fkey"     ::: Ref "role_id" "roles"
     ] :=>

    '[ "employee_id" ::: Required 'PGint8
     , "role_id"     ::: Required 'PGint8
     ]
  )
