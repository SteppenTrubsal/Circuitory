{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.Roles.Scheme where

import           Db.Types.Common

import           Squeal.PostgreSQL


type RoleTable = 'Table
  ( '[ "roles_pkey"     ::: 'PrimaryKey '["id"]
     , "roles_code_key" ::: 'Unique '["code"]
     , "roles_name_key" ::: 'Unique '["name"]
     ] :=>

    '[ "id"   ::: Defaulted 'PGint8
     , "code" ::: Required 'PGtext
     , "name" ::: Required 'PGtext
     ]
  )
