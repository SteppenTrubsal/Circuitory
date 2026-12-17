{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.CustomerOrders.Scheme where

import           Db.Types.Common
import           Db.Types.Enums.Scheme

import           Squeal.PostgreSQL


type CustomerOrderTable = 'Table
  ( '[ "customer_orders_pkey"            ::: 'PrimaryKey '["id"]
     , "customer_orders_client_id_fkey"  ::: Ref "client_id" "clients"
     , "customer_orders_manager_id_fkey" ::: Ref "manager_id" "employees"
     ] :=>

    '[ "id"           ::: Defaulted 'PGint8
     , "client_id"    ::: Required 'PGint8
     , "manager_id"   ::: Required 'PGint8
     , "created_on"   ::: Defaulted 'PGdate
     , "due_on"       ::: Required 'PGdate
     , "status"       ::: Defaulted ('PGenum OrderStatusLabels)
     , "pause_reason" ::: Nullable 'PGtext
     ]
  )
