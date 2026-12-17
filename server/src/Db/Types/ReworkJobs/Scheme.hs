{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.ReworkJobs.Scheme where

import           Db.Types.Common
import           Db.Types.Enums.Scheme

import           Squeal.PostgreSQL


-- production_job_id заполняется триггером из исходной проверки,
-- поэтому при вставке передаётся DEFAULT.
type ReworkJobTable = 'Table
  ( '[ "rework_jobs_pkey"                                   ::: 'PrimaryKey '["id"]
     , "rework_jobs_source_check_id_production_job_id_fkey" ::: Refs '["source_check_id", "production_job_id"] "quality_checks" '["id", "production_job_id"]
     , "rework_jobs_assignee_id_fkey"                       ::: Ref "assignee_id" "employees"
     , "rework_jobs_source_check_id_key"                    ::: 'Unique '["source_check_id"]
     , "rework_jobs_id_production_job_id_key"               ::: 'Unique '["id", "production_job_id"]
     ] :=>

    '[ "id"                ::: Defaulted 'PGint8
     , "source_check_id"   ::: Required 'PGint8
     , "production_job_id" ::: Defaulted 'PGint8
     , "assignee_id"       ::: Required 'PGint8
     , "quantity"          ::: Required 'PGint4
     , "work_description"  ::: Required 'PGtext
     , "started_at"        ::: Nullable 'PGtimestamptz
     , "finished_at"       ::: Nullable 'PGtimestamptz
     , "status"            ::: Defaulted ('PGenum ReworkStatusLabels)
     ]
  )
