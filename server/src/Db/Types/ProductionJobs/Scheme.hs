{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.ProductionJobs.Scheme where

import           Db.Types.Common
import           Db.Types.Enums.Scheme

import           Squeal.PostgreSQL


-- model_id заполняется триггером из строки заказа, поэтому при вставке
-- передаётся DEFAULT; вместе с order_line_id и bom_id он образует
-- составные внешние ключи.
type ProductionJobTable = 'Table
  ( '[ "production_jobs_pkey"                        ::: 'PrimaryKey '["id"]
     , "production_jobs_order_line_id_model_id_fkey" ::: Refs '["order_line_id", "model_id"] "order_lines" '["id", "model_id"]
     , "production_jobs_bom_id_model_id_fkey"        ::: Refs '["bom_id", "model_id"] "bom_versions" '["id", "model_id"]
     , "production_jobs_assignee_id_fkey"            ::: Ref "assignee_id" "employees"
     ] :=>

    '[ "id"                ::: Defaulted 'PGint8
     , "order_line_id"     ::: Required 'PGint8
     , "model_id"          ::: Defaulted 'PGint8
     , "bom_id"            ::: Required 'PGint8
     , "assignee_id"       ::: Required 'PGint8
     , "planned_qty"       ::: Required 'PGint4
     , "produced_qty"      ::: Defaulted 'PGint4
     , "max_rework_cycles" ::: Defaulted 'PGint4
     , "started_at"        ::: Nullable 'PGtimestamptz
     , "finished_at"       ::: Nullable 'PGtimestamptz
     , "status"            ::: Defaulted ('PGenum JobStatusLabels)
     ]
  )
