{-# LANGUAGE DerivingVia        #-}
{-# LANGUAGE OverloadedStrings  #-}
module Protocol.Code where

import           Data.Aeson
import           Data.List
import           Data.Text  (Text)


class (Bounded a, Enum a) => WireCode a where
  wireCode :: a -> Text

parseCode :: WireCode a => Text -> Maybe a
parseCode s = find ((== s) . wireCode) [minBound .. maxBound]

newtype Code a
  = Code a

instance WireCode a => ToJSON (Code a) where
  toJSON (Code x) = toJSON (wireCode x)

instance WireCode a => FromJSON (Code a) where
  parseJSON = withText "code" $ \s ->
    maybe (fail "Unknown protocol code") (pure . Code) (parseCode s)

data Role
  = SalesProc
  | ProdLead
  | Assembler
  | Quality
  | Warehouse
  | Admin
  deriving stock (Eq, Ord, Show, Enum, Bounded)
  deriving (FromJSON, ToJSON)
    via Code Role

instance WireCode Role where
  wireCode SalesProc = "sales_procurement"
  wireCode ProdLead  = "production_lead"
  wireCode Assembler = "assembler"
  wireCode Quality   = "quality"
  wireCode Warehouse = "warehouse"
  wireCode Admin     = "administrator"


data OrderStatus
  = Accepted
  | InProd
  | ReadyToShip
  | OrderPaused
  | OrderCompleted
  | OrderCancelled
  deriving stock (Eq, Show, Enum, Bounded)
  deriving (FromJSON, ToJSON)
    via Code OrderStatus

instance WireCode OrderStatus where
  wireCode Accepted       = "accepted"
  wireCode InProd         = "production"
  wireCode ReadyToShip    = "ready"
  wireCode OrderPaused    = "paused"
  wireCode OrderCompleted = "completed"
  wireCode OrderCancelled = "cancelled"


data PurchaseStatus
  = Ordered
  | PartiallyReceived
  | PurchaseReceived
  | PurchaseCancelled
  deriving stock (Eq, Show, Enum, Bounded)
  deriving (FromJSON, ToJSON)
    via Code PurchaseStatus

instance WireCode PurchaseStatus where
  wireCode Ordered           = "ordered"
  wireCode PartiallyReceived = "partial"
  wireCode PurchaseReceived  = "received"
  wireCode PurchaseCancelled = "cancelled"



data JobStatus
  = Planned
  | Assembling
  | OnQualityControl
  | JobPaused
  | JobCompleted
  deriving stock (Eq, Show, Enum, Bounded)
  deriving (FromJSON, ToJSON)
    via Code JobStatus

instance WireCode JobStatus where
  wireCode Planned          = "planned"
  wireCode Assembling       = "assembling"
  wireCode OnQualityControl = "quality"
  wireCode JobPaused        = "paused"
  wireCode JobCompleted     = "completed"


data ReworkStatus
  = Assigned
  | InProgress
  | AwaitingCheck
  | ReworkCompleted
  deriving stock (Eq, Show, Enum, Bounded)
  deriving (FromJSON, ToJSON)
    via Code ReworkStatus

instance WireCode ReworkStatus where
  wireCode Assigned        = "assigned"
  wireCode InProgress      = "in_progress"
  wireCode AwaitingCheck   = "awaiting_check"
  wireCode ReworkCompleted = "completed"
