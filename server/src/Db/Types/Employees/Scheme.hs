{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.Employees.Scheme where

import           Db.Types.Common

import           Squeal.PostgreSQL


type EmployeeTable = 'Table
  ( '[ "employees_pkey" ::: 'PrimaryKey '["id"] ] :=>

    '[ "id"        ::: Defaulted 'PGint8
     , "full_name" ::: Required 'PGtext
     , "phone"     ::: Nullable 'PGtext
     , "position"  ::: Required 'PGtext
     , "active"    ::: Defaulted 'PGbool
     , "login"     ::: Required 'PGtext
     , "password"  ::: Required 'PGtext
     ]
  )
