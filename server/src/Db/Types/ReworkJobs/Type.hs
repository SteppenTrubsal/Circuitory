{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.ReworkJobs.Type where

import           Data.Int                     (Int32)
import           Data.Text                    (Text)
import           Data.Time                    (UTCTime)

import           Db.Types.Common
import           Db.Types.Enums               (ReworkStatus)
import           Db.Types.Employees.Type      (Employee)
import           Db.Types.ProductionJobs.Type (ProductionJob)
import           Db.Types.QualityChecks.Type  (QualityCheck)

import           GHC.Generics

import qualified Generics.SOP                 as SOP


data ReworkJob = ReworkJob
  { id                :: Id ReworkJob
  , source_check_id   :: Id QualityCheck
  , production_job_id :: Id ProductionJob
  , assignee_id       :: Id Employee
  , quantity          :: Int32
  , work_description  :: Text
  , started_at        :: Maybe UTCTime
  , finished_at       :: Maybe UTCTime
  , status            :: ReworkStatus
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
