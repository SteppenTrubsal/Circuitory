{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.EmployeesRoles.Scheme where

import           Db.Types.Common

import           Squeal.PostgreSQL

type EmployeeRoleTable = 'Table
  ( '[ "employee_roles_pkey"                    ::: 'PrimaryKey '["id"]
     , "employee_roles_employee_id_fkey"        ::: Ref "employee_id" "employees"
     , "employee_roles_role_id_fkey"            ::: Ref "role_id" "roles"
     , "employee_roles_employee_id_role_id_key" ::: 'Unique '["employee_id", "role_id"]
     ] :=>

    '[ "id"          ::: Defaulted 'PGint8
     , "employee_id" ::: Required 'PGint8
     , "role_id"     ::: Required 'PGint8
     ]
  )
