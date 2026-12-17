{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.Purchases.Scheme where

import           Db.Types.Common
import           Db.Types.Enums.Scheme

import           Squeal.PostgreSQL


type PurchaseTable = 'Table
  ( '[ "purchases_pkey"             ::: 'PrimaryKey '["id"]
     , "purchases_supplier_id_fkey" ::: Ref "supplier_id" "suppliers"
     , "purchases_manager_id_fkey"  ::: Ref "manager_id" "employees"
     ] :=>

    '[ "id"          ::: Defaulted 'PGint8
     , "supplier_id" ::: Required 'PGint8
     , "manager_id"  ::: Required 'PGint8
     , "created_on"  ::: Defaulted 'PGdate
     , "expected_on" ::: Required 'PGdate
     , "status"      ::: Defaulted ('PGenum PurchaseStatusLabels)
     ]
  )
