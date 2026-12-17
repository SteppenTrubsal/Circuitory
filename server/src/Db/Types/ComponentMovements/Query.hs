{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE OverloadedLabels   #-}
{-# LANGUAGE TypeApplications   #-}
{-# LANGUAGE DataKinds          #-}
module Db.Types.ComponentMovements.Query where

import           Data.Scientific                  (Scientific)

import           Db.Interface.Type
import           Db.Types.Common
import           Db.Types.ComponentMovements.Type (ComponentMovement)
import           Db.Types.Components.Type         (Component)
import           Db.Types.Employees.Type          (Employee)
import           Db.Types.Enums                   (ComponentMovementKind (..))
import           Db.Types.ProductionJobs.Type     (ProductionJob)
import           Db.Types.PurchaseLines.Type      (PurchaseLine)
import           Db.Types.ReworkJobs.Type         (ReworkJob)
import           Db.Utility

import           Squeal.PostgreSQL


-- Основание операции: ровно одно из трёх.
data ComponentBasis
  = PurchaseBasis (Id PurchaseLine)
  | JobBasis (Id ProductionJob)
  | ReworkBasis (Id ReworkJob)
  deriving stock (Eq, Show)

data MovementDetails = MovementDetails
  { component_id   :: Id Component
  , quantity       :: Scientific
  , storekeeper_id :: Id Employee
  }
  deriving stock (Eq, Show)

componentMovements :: Id Component -> DbAct [ComponentMovement]
componentMovements component = readTable #component_movements
  (where_ (#component_id .== param @1)) (Only component)

jobMovements :: Id ProductionJob -> DbAct [ComponentMovement]
jobMovements job = readTable #component_movements
  (where_ (#production_job_id .== param @1)) (Only job)

receiveComponents :: Id PurchaseLine -> MovementDetails -> DbAct ComponentMovement
receiveComponents line = recordMovement ComponentReceipt (PurchaseBasis line)

issueComponents :: Either (Id ProductionJob) (Id ReworkJob) -> MovementDetails -> DbAct ComponentMovement
issueComponents target = recordMovement ComponentIssue (either JobBasis ReworkBasis target)

returnComponents :: Either (Id ProductionJob) (Id ReworkJob) -> MovementDetails -> DbAct ComponentMovement
returnComponents target = recordMovement ComponentReturn (either JobBasis ReworkBasis target)

-- Время операции заполняет база; остатки и лимиты проверяют её правила.
recordMovement :: ComponentMovementKind -> ComponentBasis -> MovementDetails -> DbAct ComponentMovement
recordMovement kind basis details = insertRow #component_movements
  (Values_ (Default `as` #id
    :* Default `as` #occurred_at
    :* Set (param @1) `as` #kind
    :* Set (param @2) `as` #component_id
    :* Set (param @3) `as` #quantity
    :* Set (param @4) `as` #storekeeper_id
    :* Set (param @5) `as` #purchase_line_id
    :* Set (param @6) `as` #production_job_id
    :* Set (param @7) `as` #rework_job_id))
  ( kind, component_id details, quantity details, storekeeper_id details
  , purchaseLine, productionJob, reworkJob )
  where
    (purchaseLine, productionJob, reworkJob) = case basis of
      PurchaseBasis line -> (Just line, Nothing, Nothing)
      JobBasis job       -> (Nothing, Just job, Nothing)
      ReworkBasis rework -> (Nothing, Nothing, Just rework)
