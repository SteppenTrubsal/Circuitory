{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE OverloadedLabels   #-}
{-# LANGUAGE TypeApplications   #-}
{-# LANGUAGE DataKinds          #-}
module Db.Types.QualityChecks.Query where

import           Data.Int                     (Int32)
import           Data.Text                    (Text)

import           Db.Interface.Type
import           Db.Types.Common
import           Db.Types.Employees.Type      (Employee)
import           Db.Types.ProductionJobs.Type (ProductionJob)
import           Db.Types.QualityChecks.Type  (QualityCheck)
import           Db.Types.ReworkJobs.Type     (ReworkJob)
import           Db.Utility

import           Squeal.PostgreSQL


data CheckResult = CheckResult
  { inspector_id :: Id Employee
  , checked_qty  :: Int32
  , good_qty     :: Int32
  , rework_qty   :: Int32
  , scrap_qty    :: Int32
  , defect_note  :: Maybe Text
  }
  deriving stock (Eq, Show)

checksForJob :: Id ProductionJob -> DbAct [QualityCheck]
checksForJob job = readTable #quality_checks
  (where_ (#production_job_id .== param @1)) (Only job)

getCheck :: Id QualityCheck -> DbAct (Maybe QualityCheck)
getCheck = findById #quality_checks

-- Первичная проверка охватывает весь выпуск задания.
recordInitialCheck :: Id ProductionJob -> CheckResult -> DbAct QualityCheck
recordInitialCheck job = recordCheck job Nothing

-- Повторная проверка охватывает весь объём доработки и закрывает её.
recordRecheck :: Id ProductionJob -> Id ReworkJob -> CheckResult -> DbAct QualityCheck
recordRecheck job rework = recordCheck job (Just rework)

-- Номер цикла и время проверки заполняет база.
recordCheck :: Id ProductionJob -> Maybe (Id ReworkJob) -> CheckResult -> DbAct QualityCheck
recordCheck job rework result = insertRow #quality_checks
  (Values_ (Default `as` #id
    :* Set (param @1) `as` #production_job_id
    :* Set (param @2) `as` #rework_job_id
    :* Set (param @3) `as` #inspector_id
    :* Default `as` #checked_at
    :* Set (param @4) `as` #checked_qty
    :* Set (param @5) `as` #good_qty
    :* Set (param @6) `as` #rework_qty
    :* Set (param @7) `as` #scrap_qty
    :* Default `as` #cycle_no
    :* Set (param @8) `as` #defect_note))
  ( job, rework, inspector_id result, checked_qty result, good_qty result
  , rework_qty result, scrap_qty result, defect_note result )
