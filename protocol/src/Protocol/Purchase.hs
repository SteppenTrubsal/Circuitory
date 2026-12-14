{-# LANGUAGE DeriveGeneric  #-}
{-# LANGUAGE DeriveAnyClass #-}
module Protocol.Purchase where

import           Data.Aeson         (FromJSON, ToJSON)
import           Data.List.NonEmpty (NonEmpty)
import           Data.Text          (Text)

import           GHC.Generics       (Generic)

import           Protocol

data PurchaseSummary = PurchaseSummary
  { psNumber        :: DocumentNumber
  , psSupplierName  :: Text
  , psManagerName   :: Text
  , psExpectedOn    :: Day
  , psStatus        :: PurchaseStatus
  , psReceivedLines :: Int
  , psLineCount     :: Int
  , psOverdue       :: Bool
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Receipt = Receipt
  { rOccurredAt      :: Timestamp
  , rQuantity        :: Quantity
  , rStorekeeperName :: Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data PurchaseLine = PurchaseLine
  { plComponent    :: Item
  , plQuantity     :: Quantity
  , plReceivedQty  :: Quantity
  , plRemainingQty :: Quantity
  , plUnitPrice    :: Money
  , plAmount       :: Money
  , plReceipts     :: [Receipt]
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Purchase = Purchase
  { pSupplier    :: ContactDetails
  , pManagerName :: Text
  , pCreatedOn   :: Day
  , pExpectedOn  :: Day
  , pStatus      :: PurchaseStatus
  , pLines       :: NonEmpty PurchaseLine
  , pTotalAmount :: Money
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Need = Need
  { nComponent :: Item
  , nNeeded    :: Quantity
  , nOnHand    :: Quantity
  , nInTransit :: Quantity
  , nToBuy     :: Quantity
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data IssuedPart = IssuedPart
  { ipName     :: Text
  , ipUnit     :: Text
  , ipQuantity :: Quantity
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data RepairNeed = RepairNeed
  { rnNumber          :: DocumentNumber
  , rnModel           :: Device
  , rnWorkDescription :: Text
  , rnIssued          :: [IssuedPart]
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Needs = Needs
  { nComponents :: [Need]
  , nReworks    :: [RepairNeed]
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data PurchaseItem = PurchaseItem
  { piSku       :: Text
  , piQuantity  :: Quantity
  , piUnitPrice :: Money
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data NewPurchase = NewPurchase
  { npSupplier   :: Text
  , npExpectedOn :: Day
  , npLines      :: NonEmpty PurchaseItem
  }
  deriving (Eq, Generic, FromJSON, ToJSON)
