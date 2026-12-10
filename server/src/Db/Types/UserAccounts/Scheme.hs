{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.UserAccounts.Scheme where

import           Db.Types.Common

import           Squeal.PostgreSQL


type UserAccountTable = 'Table
  ( '[ "user_accounts_pkey"             ::: 'PrimaryKey '["employee_id"]
     , "user_accounts_employee_id_fkey" ::: Ref "employee_id" "employees"
     , "user_accounts_username_key"     ::: 'Unique '["username"]
     ] :=>

    '[ "employee_id"   ::: Required 'PGint8
     , "username"      ::: Required 'PGtext
     , "password_salt" ::: Required 'PGbytea
     , "password_hash" ::: Required 'PGbytea
     , "enabled"       ::: Defaulted 'PGbool
     ]
  )
