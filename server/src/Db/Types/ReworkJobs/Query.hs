{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE OverloadedLabels   #-}
{-# LANGUAGE TypeApplications   #-}
{-# LANGUAGE DataKinds          #-}
module Db.Types.ReworkJobs.Query where

import           Data.Int                     (Int32)
import           Data.Text                    (Text)
import           Data.Time                    (UTCTime)

import           Db.Interface.Type
import           Db.Types.Common
import           Db.Types.Employees.Type      (Employee)
import           Db.Types.Enums               (ReworkStatus (..))
import           Db.Types.ProductionJobs.Type (ProductionJob)
import           Db.Types.QualityChecks.Type  (QualityCheck)
import           Db.Types.ReworkJobs.Type     (ReworkJob)
import           Db.Utility

import           Squeal.PostgreSQL


data ReworkDetails = ReworkDetails
  { source_check_id  :: Id QualityCheck
  , assignee_id      :: Id Employee
  , quantity         :: Int32
  , work_description :: Text
  }
  deriving stock (Eq, Show)

reworksForJob :: Id ProductionJob -> DbAct [ReworkJob]
reworksForJob job = readTable #rework_jobs
  (where_ (#production_job_id .== param @1)) (Only job)

reworksForAssignee :: Id Employee -> DbAct [ReworkJob]
reworksForAssignee employee = readTable #rework_jobs
  (where_ (#assignee_id .== param @1)) (Only employee)

getRework :: Id ReworkJob -> DbAct (Maybe ReworkJob)
getRework = findById #rework_jobs

-- Производственное задание база берёт из исходной проверки.
createRework :: ReworkDetails -> DbAct ReworkJob
createRework details = insertRow #rework_jobs
  (Values_ (Default `as` #id
    :* Set (param @1) `as` #source_check_id
    :* Default `as` #production_job_id
    :* Set (param @2) `as` #assignee_id
    :* Set (param @3) `as` #quantity
    :* Set (param @4) `as` #work_description
    :* Set null_ `as` #started_at
    :* Set null_ `as` #finished_at
    :* Default `as` #status))
  ( source_check_id details, assignee_id details
  , quantity details, work_description details )

startRework :: Id ReworkJob -> UTCTime -> DbAct ReworkJob
startRework rework at = updateRow #rework_jobs
  (Set (param @2) `as` #started_at
    :* Set (param @3) `as` #status)
  (#id .== param @1) (rework, Just at, ReworkInProgress)

-- Завершённая доработка ждёт повторной проверки; закрывает её сама проверка.
finishRework :: Id ReworkJob -> UTCTime -> DbAct ReworkJob
finishRework rework at = updateRow #rework_jobs
  (Set (param @2) `as` #finished_at
    :* Set (param @3) `as` #status)
  (#id .== param @1) (rework, Just at, ReworkAwaitingCheck)
