{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.ComponentMovements.Scheme where

import           Db.Types.Common
import           Db.Types.Enums.Scheme

import           Squeal.PostgreSQL


type ComponentMovementTable = 'Table
  ( '[ "component_movements_pkey"                               ::: 'PrimaryKey '["id"]
     , "component_movements_component_id_fkey"                  ::: Ref "component_id" "components"
     , "component_movements_storekeeper_id_fkey"                ::: Ref "storekeeper_id" "employees"
     , "component_movements_purchase_line_id_component_id_fkey" ::: Refs '["purchase_line_id", "component_id"] "purchase_lines" '["id", "component_id"]
     , "component_movements_production_job_id_fkey"             ::: Ref "production_job_id" "production_jobs"
     , "component_movements_rework_job_id_fkey"                 ::: Ref "rework_job_id" "rework_jobs"
     ] :=>

    '[ "id"                ::: Defaulted 'PGint8
     , "occurred_at"       ::: Defaulted 'PGtimestamptz
     , "kind"              ::: Required ('PGenum ComponentMovementKindLabels)
     , "component_id"      ::: Required 'PGint8
     , "quantity"          ::: Required 'PGnumeric
     , "storekeeper_id"    ::: Required 'PGint8
     , "purchase_line_id"  ::: Nullable 'PGint8
     , "production_job_id" ::: Nullable 'PGint8
     , "rework_job_id"     ::: Nullable 'PGint8
     ]
  )
