{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.Clients.Scheme where

import           Db.Types.Common

import           Squeal.PostgreSQL


type ClientTable = 'Table
  ( '[ "clients_pkey" ::: 'PrimaryKey '["id"]] :=>

    '[ "id"    ::: Defaulted 'PGint8
     , "name"  ::: Required 'PGtext
     , "phone" ::: Required 'PGtext
     , "email" ::: Nullable 'PGtext
     ]
  )
