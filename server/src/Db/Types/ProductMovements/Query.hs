{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE DataKinds        #-}
module Db.Types.ProductMovements.Query where

import           Data.Int                       (Int32)

import           Db.Interface.Type
import           Db.Types.Common
import           Db.Types.Employees.Type        (Employee)
import           Db.Types.Enums                 (ProductMovementKind (..))
import           Db.Types.OrderLines.Type       (OrderLine)
import           Db.Types.ProductMovements.Type (ProductMovement)
import           Db.Types.QualityChecks.Type    (QualityCheck)
import           Db.Utility

import           Squeal.PostgreSQL


lineMovements :: Id OrderLine -> DbAct [ProductMovement]
lineMovements line = readTable #product_movements
  (where_ (#order_line_id .== param @1)) (Only line)

-- Приёмка равна годной части проверки и оформляется по ней один раз.
acceptProducts :: Id QualityCheck -> Id OrderLine -> Int32 -> Id Employee -> DbAct ProductMovement
acceptProducts qualityCheck line quantity storekeeper =
  recordMovement ProductReceipt line quantity storekeeper (Just qualityCheck)

shipProducts :: Id OrderLine -> Int32 -> Id Employee -> DbAct ProductMovement
shipProducts line quantity storekeeper =
  recordMovement ProductShipment line quantity storekeeper Nothing

recordMovement
  :: ProductMovementKind -> Id OrderLine -> Int32 -> Id Employee -> Maybe (Id QualityCheck)
  -> DbAct ProductMovement
recordMovement kind line quantity storekeeper qualityCheck = insertRow #product_movements
  (Values_ (Default `as` #id
    :* Default `as` #occurred_at
    :* Set (param @1) `as` #kind
    :* Set (param @2) `as` #order_line_id
    :* Set (param @3) `as` #quantity
    :* Set (param @4) `as` #storekeeper_id
    :* Set (param @5) `as` #quality_check_id))
  (kind, line, quantity, storekeeper, qualityCheck)
