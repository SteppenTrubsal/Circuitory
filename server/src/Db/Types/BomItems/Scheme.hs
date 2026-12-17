{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.BomItems.Scheme where

import           Db.Types.Common

import           Squeal.PostgreSQL


type BomItemTable = 'Table
  ( '[ "bom_items_pkey"              ::: 'PrimaryKey '["bom_id", "component_id"]
     , "bom_items_bom_id_fkey"       ::: Ref "bom_id" "bom_versions"
     , "bom_items_component_id_fkey" ::: Ref "component_id" "components"
     ] :=>

    '[ "bom_id"       ::: Required 'PGint8
     , "component_id" ::: Required 'PGint8
     , "quantity"     ::: Required 'PGnumeric
     ]
  )
