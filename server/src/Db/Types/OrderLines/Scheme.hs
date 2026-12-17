{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.OrderLines.Scheme where

import           Db.Types.Common

import           Squeal.PostgreSQL


type OrderLineTable = 'Table
  ( '[ "order_lines_pkey"                  ::: 'PrimaryKey '["id"]
     , "order_lines_order_id_fkey"         ::: Ref "order_id" "customer_orders"
     , "order_lines_model_id_fkey"         ::: Ref "model_id" "device_models"
     , "order_lines_order_id_model_id_key" ::: 'Unique '["order_id", "model_id"]
     , "order_lines_id_model_id_key"       ::: 'Unique '["id", "model_id"]
     ] :=>

    '[ "id"         ::: Defaulted 'PGint8
     , "order_id"   ::: Required 'PGint8
     , "model_id"   ::: Required 'PGint8
     , "quantity"   ::: Required 'PGint4
     , "unit_price" ::: Required 'PGnumeric
     ]
  )
