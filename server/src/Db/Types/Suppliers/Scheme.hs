{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.Suppliers.Scheme where

import           Db.Types.Common

import           Squeal.PostgreSQL


type SupplierTable = 'Table
  ( '[ "suppliers_pkey" ::: 'PrimaryKey '["id"] ] :=>

    '[ "id"    ::: Defaulted 'PGint8
     , "name"  ::: Required 'PGtext
     , "phone" ::: Required 'PGtext
     , "email" ::: Nullable 'PGtext
     ]
  )
