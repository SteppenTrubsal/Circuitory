{-# LANGUAGE DerivingStrategies    #-}
{-# LANGUAGE DataKinds             #-}
{-# LANGUAGE TypeFamilies          #-}
{-# LANGUAGE FlexibleContexts      #-}
{-# LANGUAGE FlexibleInstances     #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE OverloadedStrings     #-}
module Db.Types.Enums.Type where

import           Control.Monad.Except

import           Data.List                        (find)
import           Data.Text                        (Text)

import           Db.Types.Enums.Scheme

import           Squeal.PostgreSQL.Session.Decode
import           Squeal.PostgreSQL.Session.Encode
import           Squeal.PostgreSQL.Type.PG
import           Squeal.PostgreSQL.Type.Schema

-- Метки перечислений PostgreSQL записываются строчными буквами,
-- поэтому соответствие конструкторам задаётся явно.
class (Bounded a, Enum a) => Labelled a where
  pgLabel :: a -> Text

fromLabel :: (MonadError Text m, Labelled a) => Text -> Text -> m a
fromLabel typeName text =
  maybe (throwError ("unknown " <> typeName <> " label: " <> text)) pure $
    find ((== text) . pgLabel) [minBound .. maxBound]


data OrderStatus
  = OrderAccepted
  | OrderProduction
  | OrderReady
  | OrderCompleted
  | OrderPaused
  | OrderCancelled
  deriving stock (Eq, Ord, Show, Enum, Bounded)

instance Labelled OrderStatus where
  pgLabel OrderAccepted   = "accepted"
  pgLabel OrderProduction = "production"
  pgLabel OrderReady      = "ready"
  pgLabel OrderCompleted  = "completed"
  pgLabel OrderPaused     = "paused"
  pgLabel OrderCancelled  = "cancelled"

instance IsPG OrderStatus where
  type PG OrderStatus = 'PGenum OrderStatusLabels
instance ToPG db OrderStatus where
  toPG = toPG . pgLabel
instance FromPG OrderStatus where
  fromPG = fromPG >>= fromLabel "order_status"


data PurchaseStatus
  = PurchaseOrdered
  | PurchasePartial
  | PurchaseReceived
  | PurchaseCancelled
  deriving stock (Eq, Ord, Show, Enum, Bounded)

instance Labelled PurchaseStatus where
  pgLabel PurchaseOrdered   = "ordered"
  pgLabel PurchasePartial   = "partial"
  pgLabel PurchaseReceived  = "received"
  pgLabel PurchaseCancelled = "cancelled"

instance IsPG PurchaseStatus where
  type PG PurchaseStatus = 'PGenum PurchaseStatusLabels
instance ToPG db PurchaseStatus where
  toPG = toPG . pgLabel
instance FromPG PurchaseStatus where
  fromPG = fromPG >>= fromLabel "purchase_status"


data JobStatus
  = JobPlanned
  | JobAssembling
  | JobQuality
  | JobCompleted
  | JobPaused
  deriving stock (Eq, Ord, Show, Enum, Bounded)

instance Labelled JobStatus where
  pgLabel JobPlanned    = "planned"
  pgLabel JobAssembling = "assembling"
  pgLabel JobQuality    = "quality"
  pgLabel JobCompleted  = "completed"
  pgLabel JobPaused     = "paused"

instance IsPG JobStatus where
  type PG JobStatus = 'PGenum JobStatusLabels
instance ToPG db JobStatus where
  toPG = toPG . pgLabel
instance FromPG JobStatus where
  fromPG = fromPG >>= fromLabel "job_status"


data ReworkStatus
  = ReworkAssigned
  | ReworkInProgress
  | ReworkAwaitingCheck
  | ReworkCompleted
  deriving stock (Eq, Ord, Show, Enum, Bounded)

instance Labelled ReworkStatus where
  pgLabel ReworkAssigned      = "assigned"
  pgLabel ReworkInProgress    = "in_progress"
  pgLabel ReworkAwaitingCheck = "awaiting_check"
  pgLabel ReworkCompleted     = "completed"

instance IsPG ReworkStatus where
  type PG ReworkStatus = 'PGenum ReworkStatusLabels
instance ToPG db ReworkStatus where
  toPG = toPG . pgLabel
instance FromPG ReworkStatus where
  fromPG = fromPG >>= fromLabel "rework_status"


data ComponentMovementKind
  = ComponentReceipt
  | ComponentIssue
  | ComponentReturn
  deriving stock (Eq, Ord, Show, Enum, Bounded)

instance Labelled ComponentMovementKind where
  pgLabel ComponentReceipt = "receipt"
  pgLabel ComponentIssue   = "issue"
  pgLabel ComponentReturn  = "return"

instance IsPG ComponentMovementKind where
  type PG ComponentMovementKind = 'PGenum ComponentMovementKindLabels
instance ToPG db ComponentMovementKind where
  toPG = toPG . pgLabel
instance FromPG ComponentMovementKind where
  fromPG = fromPG >>= fromLabel "component_movement_kind"


data ProductMovementKind
  = ProductReceipt
  | ProductShipment
  deriving stock (Eq, Ord, Show, Enum, Bounded)

instance Labelled ProductMovementKind where
  pgLabel ProductReceipt  = "receipt"
  pgLabel ProductShipment = "shipment"

instance IsPG ProductMovementKind where
  type PG ProductMovementKind = 'PGenum ProductMovementKindLabels
instance ToPG db ProductMovementKind where
  toPG = toPG . pgLabel
instance FromPG ProductMovementKind where
  fromPG = fromPG >>= fromLabel "product_movement_kind"
