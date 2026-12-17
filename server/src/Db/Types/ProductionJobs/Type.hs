{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.ProductionJobs.Type where

import           Data.Int                   (Int32)
import           Data.Time                  (UTCTime)

import           Db.Types.Common
import           Db.Types.Enums             (JobStatus)
import           Db.Types.BomVersions.Type  (BomVersion)
import           Db.Types.DeviceModels.Type (DeviceModel)
import           Db.Types.Employees.Type    (Employee)
import           Db.Types.OrderLines.Type   (OrderLine)

import           GHC.Generics

import qualified Generics.SOP               as SOP


data ProductionJob = ProductionJob
  { id                :: Id ProductionJob
  , order_line_id     :: Id OrderLine
  , model_id          :: Id DeviceModel
  , bom_id            :: Id BomVersion
  , assignee_id       :: Id Employee
  , planned_qty       :: Int32
  , produced_qty      :: Int32
  , max_rework_cycles :: Int32
  , started_at        :: Maybe UTCTime
  , finished_at       :: Maybe UTCTime
  , status            :: JobStatus
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
