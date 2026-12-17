{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE OverloadedLabels   #-}
{-# LANGUAGE TypeApplications   #-}
{-# LANGUAGE DataKinds          #-}
module Db.Types.ProductionJobs.Query where

import           Data.Int                     (Int32)
import           Data.Time                    (UTCTime)

import           Db.Interface.Type
import           Db.Types.BomVersions.Type    (BomVersion)
import           Db.Types.Common
import           Db.Types.Employees.Type      (Employee)
import           Db.Types.Enums               (JobStatus (..))
import           Db.Types.OrderLines.Type     (OrderLine)
import           Db.Types.ProductionJobs.Type (ProductionJob)
import           Db.Utility

import           Squeal.PostgreSQL


data JobDetails = JobDetails
  { order_line_id     :: Id OrderLine
  , bom_id            :: Id BomVersion
  , assignee_id       :: Id Employee
  , planned_qty       :: Int32
  , max_rework_cycles :: Int32
  }
  deriving stock (Eq, Show)

listJobs :: DbAct [ProductionJob]
listJobs = readTable #production_jobs id ()

getJob :: Id ProductionJob -> DbAct (Maybe ProductionJob)
getJob = findById #production_jobs

jobsForLine :: Id OrderLine -> DbAct [ProductionJob]
jobsForLine line = readTable #production_jobs
  (where_ (#order_line_id .== param @1)) (Only line)

jobsForAssignee :: Id Employee -> DbAct [ProductionJob]
jobsForAssignee employee = readTable #production_jobs
  (where_ (#assignee_id .== param @1)) (Only employee)

-- Модель задания база берёт из строки заказа.
createJob :: JobDetails -> DbAct ProductionJob
createJob details = insertRow #production_jobs
  (Values_ (Default `as` #id
    :* Set (param @1) `as` #order_line_id
    :* Default `as` #model_id
    :* Set (param @2) `as` #bom_id
    :* Set (param @3) `as` #assignee_id
    :* Set (param @4) `as` #planned_qty
    :* Default `as` #produced_qty
    :* Set (param @5) `as` #max_rework_cycles
    :* Set null_ `as` #started_at
    :* Set null_ `as` #finished_at
    :* Default `as` #status))
  ( order_line_id details, bom_id details, assignee_id details
  , planned_qty details, max_rework_cycles details )

startJob :: Id ProductionJob -> UTCTime -> DbAct ProductionJob
startJob job at = updateRow #production_jobs
  (Set (param @2) `as` #started_at
    :* Set (param @3) `as` #status)
  (#id .== param @1) (job, Just at, JobAssembling)

-- Выпуск должен быть обеспечен выданными компонентами; после него партия ждёт проверки.
recordOutput :: Id ProductionJob -> Int32 -> DbAct ProductionJob
recordOutput job produced = updateRow #production_jobs
  (Set (param @2) `as` #produced_qty
    :* Set (param @3) `as` #status)
  (#id .== param @1) (job, produced, JobQuality)

completeJob :: Id ProductionJob -> UTCTime -> DbAct ProductionJob
completeJob job at = updateRow #production_jobs
  (Set (param @2) `as` #finished_at
    :* Set (param @3) `as` #status)
  (#id .== param @1) (job, Just at, JobCompleted)

setJobStatus :: Id ProductionJob -> JobStatus -> DbAct ProductionJob
setJobStatus job status = updateRow #production_jobs
  (Set (param @2) `as` #status) (#id .== param @1) (job, status)
