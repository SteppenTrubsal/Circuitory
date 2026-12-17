{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.PurchaseLines.Scheme where

import           Db.Types.Common

import           Squeal.PostgreSQL


type PurchaseLineTable = 'Table
  ( '[ "purchase_lines_pkey"                         ::: 'PrimaryKey '["id"]
     , "purchase_lines_purchase_id_fkey"             ::: Ref "purchase_id" "purchases"
     , "purchase_lines_component_id_fkey"            ::: Ref "component_id" "components"
     , "purchase_lines_purchase_id_component_id_key" ::: 'Unique '["purchase_id", "component_id"]
     , "purchase_lines_id_component_id_key"          ::: 'Unique '["id", "component_id"]
     ] :=>

    '[ "id"           ::: Defaulted 'PGint8
     , "purchase_id"  ::: Required 'PGint8
     , "component_id" ::: Required 'PGint8
     , "quantity"     ::: Required 'PGnumeric
     , "unit_price"   ::: Required 'PGnumeric
     ]
  )
