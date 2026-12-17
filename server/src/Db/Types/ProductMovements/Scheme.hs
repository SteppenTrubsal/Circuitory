{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.ProductMovements.Scheme where

import           Db.Types.Common
import           Db.Types.Enums.Scheme

import           Squeal.PostgreSQL


type ProductMovementTable = 'Table
  ( '[ "product_movements_pkey"                  ::: 'PrimaryKey '["id"]
     , "product_movements_order_line_id_fkey"    ::: Ref "order_line_id" "order_lines"
     , "product_movements_storekeeper_id_fkey"   ::: Ref "storekeeper_id" "employees"
     , "product_movements_quality_check_id_fkey" ::: Ref "quality_check_id" "quality_checks"
     , "product_movements_quality_check_id_key"  ::: 'Unique '["quality_check_id"]
     ] :=>

    '[ "id"               ::: Defaulted 'PGint8
     , "occurred_at"      ::: Defaulted 'PGtimestamptz
     , "kind"             ::: Required ('PGenum ProductMovementKindLabels)
     , "order_line_id"    ::: Required 'PGint8
     , "quantity"         ::: Required 'PGint4
     , "storekeeper_id"   ::: Required 'PGint8
     , "quality_check_id" ::: Nullable 'PGint8
     ]
  )
