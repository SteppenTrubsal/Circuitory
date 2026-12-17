{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.QualityChecks.Type where

import           Data.Int                     (Int32)
import           Data.Text                    (Text)
import           Data.Time                    (UTCTime)

import           Db.Types.Common
import           Db.Types.Employees.Type      (Employee)
import           Db.Types.ProductionJobs.Type (ProductionJob)
import {-# SOURCE #-} Db.Types.ReworkJobs.Type (ReworkJob)

import           GHC.Generics

import qualified Generics.SOP                 as SOP


data QualityCheck = QualityCheck
  { id                :: Id QualityCheck
  , production_job_id :: Id ProductionJob
  , rework_job_id     :: Maybe (Id ReworkJob)
  , inspector_id      :: Id Employee
  , checked_at        :: UTCTime
  , checked_qty       :: Int32
  , good_qty          :: Int32
  , rework_qty        :: Int32
  , scrap_qty         :: Int32
  , cycle_no          :: Int32
  , defect_note       :: Maybe Text
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
