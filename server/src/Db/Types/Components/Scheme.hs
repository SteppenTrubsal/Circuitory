{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.Components.Scheme where

import           Db.Types.Common

import           Squeal.PostgreSQL


type ComponentTable = 'Table
  ( '[ "components_pkey"           ::: 'PrimaryKey '["id"]
     , "components_sku_key"        ::: 'Unique '["sku"]
     , "components_unit_code_fkey" ::: 'ForeignKey '["unit_code"] "electronics" "units" '["code"]
     ] :=>

    '[ "id"        ::: Defaulted 'PGint8
     , "sku"       ::: Required 'PGtext
     , "name"      ::: Required 'PGtext
     , "unit_code" ::: Required 'PGtext
     ]
  )
