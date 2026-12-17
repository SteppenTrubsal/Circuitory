{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.ComponentMovements.Type where

import           Data.Scientific              (Scientific)
import           Data.Time                    (UTCTime)

import           Db.Types.Common
import           Db.Types.Enums               (ComponentMovementKind)
import           Db.Types.Components.Type     (Component)
import           Db.Types.Employees.Type      (Employee)
import           Db.Types.ProductionJobs.Type (ProductionJob)
import           Db.Types.PurchaseLines.Type  (PurchaseLine)
import           Db.Types.ReworkJobs.Type     (ReworkJob)

import           GHC.Generics

import qualified Generics.SOP                 as SOP


data ComponentMovement = ComponentMovement
  { id                :: Id ComponentMovement
  , occurred_at       :: UTCTime
  , kind              :: ComponentMovementKind
  , component_id      :: Id Component
  , quantity          :: Scientific
  , storekeeper_id    :: Id Employee
  , purchase_line_id  :: Maybe (Id PurchaseLine)
  , production_job_id :: Maybe (Id ProductionJob)
  , rework_job_id     :: Maybe (Id ReworkJob)
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
