{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.Views.Scheme where

import           Squeal.PostgreSQL


type ComponentStockView = 'View
  '[ "component_id" ::: 'NotNull 'PGint8
   , "quantity"     ::: 'NotNull 'PGnumeric
   ]

type OrderLineStockView = 'View
  '[ "order_line_id" ::: 'NotNull 'PGint8
   , "model_id"      ::: 'NotNull 'PGint8
   , "ordered_qty"   ::: 'NotNull 'PGint4
   , "received_qty"  ::: 'NotNull 'PGint8
   , "shipped_qty"   ::: 'NotNull 'PGint8
   , "on_hand_qty"   ::: 'NotNull 'PGint8
   ]

type ModelStockView = 'View
  '[ "model_id" ::: 'NotNull 'PGint8
   , "quantity" ::: 'NotNull 'PGnumeric
   ]

type PurchaseLineProgressView = 'View
  '[ "purchase_line_id" ::: 'NotNull 'PGint8
   , "ordered_qty"      ::: 'NotNull 'PGnumeric
   , "received_qty"     ::: 'NotNull 'PGnumeric
   , "remaining_qty"    ::: 'NotNull 'PGnumeric
   ]

type OrderTotalView = 'View
  '[ "order_id"     ::: 'NotNull 'PGint8
   , "total_amount" ::: 'NotNull 'PGnumeric
   ]
