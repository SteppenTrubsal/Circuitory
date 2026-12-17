{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.Enums.Scheme where

import           Squeal.PostgreSQL


type OrderStatusLabels =
  '["accepted", "production", "ready", "completed", "paused", "cancelled"]
type PurchaseStatusLabels =
  '["ordered", "partial", "received", "cancelled"]
type JobStatusLabels =
  '["planned", "assembling", "quality", "completed", "paused"]
type ReworkStatusLabels =
  '["assigned", "in_progress", "awaiting_check", "completed"]
type ComponentMovementKindLabels =
  '["receipt", "issue", "return"]
type ProductMovementKindLabels =
  '["receipt", "shipment"]

type OrderStatusType           = 'Typedef ('PGenum OrderStatusLabels)
type PurchaseStatusType        = 'Typedef ('PGenum PurchaseStatusLabels)
type JobStatusType             = 'Typedef ('PGenum JobStatusLabels)
type ReworkStatusType          = 'Typedef ('PGenum ReworkStatusLabels)
type ComponentMovementKindType = 'Typedef ('PGenum ComponentMovementKindLabels)
type ProductMovementKindType   = 'Typedef ('PGenum ProductMovementKindLabels)
