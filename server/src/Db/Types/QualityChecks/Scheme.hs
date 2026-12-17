{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.QualityChecks.Scheme where

import           Db.Types.Common

import           Squeal.PostgreSQL


type QualityCheckTable = 'Table
  ( '[ "quality_checks_pkey"                                 ::: 'PrimaryKey '["id"]
     , "quality_checks_production_job_id_fkey"               ::: Ref "production_job_id" "production_jobs"
     , "quality_checks_rework_job_id_production_job_id_fkey" ::: Refs '["rework_job_id", "production_job_id"] "rework_jobs" '["id", "production_job_id"]
     , "quality_checks_inspector_id_fkey"                    ::: Ref "inspector_id" "employees"
     , "quality_checks_rework_job_id_key"                    ::: 'Unique '["rework_job_id"]
     , "quality_checks_id_production_job_id_key"             ::: 'Unique '["id", "production_job_id"]
     ] :=>

    '[ "id"                ::: Defaulted 'PGint8
     , "production_job_id" ::: Required 'PGint8
     , "rework_job_id"     ::: Nullable 'PGint8
     , "inspector_id"      ::: Required 'PGint8
     , "checked_at"        ::: Defaulted 'PGtimestamptz
     , "checked_qty"       ::: Required 'PGint4
     , "good_qty"          ::: Required 'PGint4
     , "rework_qty"        ::: Required 'PGint4
     , "scrap_qty"         ::: Required 'PGint4
     , "cycle_no"          ::: Defaulted 'PGint4
     , "defect_note"       ::: Nullable 'PGtext
     ]
  )
