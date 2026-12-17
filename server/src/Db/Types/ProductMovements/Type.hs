{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.ProductMovements.Type where

import           Data.Int                    (Int32)
import           Data.Time                   (UTCTime)

import           Db.Types.Common
import           Db.Types.Enums              (ProductMovementKind)
import           Db.Types.Employees.Type     (Employee)
import           Db.Types.OrderLines.Type    (OrderLine)
import           Db.Types.QualityChecks.Type (QualityCheck)

import           GHC.Generics

import qualified Generics.SOP                as SOP


data ProductMovement = ProductMovement
  { id               :: Id ProductMovement
  , occurred_at      :: UTCTime
  , kind             :: ProductMovementKind
  , order_line_id    :: Id OrderLine
  , quantity         :: Int32
  , storekeeper_id   :: Id Employee
  , quality_check_id :: Maybe (Id QualityCheck)
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
