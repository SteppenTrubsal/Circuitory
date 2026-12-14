{- HLINT ignore "Use newtype instead of data" -}
{-# LANGUAGE DeriveGeneric  #-}
{-# LANGUAGE DeriveAnyClass #-}
module Protocol.Sales where

import           Data.Aeson         (FromJSON, ToJSON)
import           Data.List.NonEmpty (NonEmpty)
import           Data.Text          (Text)

import           GHC.Generics       (Generic)

import           Protocol

data OrderSummary = OrderSummary
  { osNumber     :: DocumentNumber
  , osClientName :: Text
  , osDueOn      :: Day
  , osStatus     :: OrderStatus
  , osOrderedQty :: Int
  , osShippedQty :: Int
  , osOverdue    :: Bool
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data ShippingLine = ShippingLine
  { slModel      :: Device
  , slOrderedQty :: Int
  , slShippedQty :: Int
  , slOnHandQty  :: Int
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data OrderLine = OrderLine
  { olShipping    :: ShippingLine
  , olReceivedQty :: Int
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Order = Order
  { oClientName  :: Text
  , oManagerName :: Text
  , oCreatedOn   :: Day
  , oDueOn       :: Day
  , oStatus      :: OrderStatus
  , oPauseReason :: Maybe Text
  , oOverdue     :: Bool
  , oLines       :: NonEmpty OrderLine
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data PricedItem = PricedItem
  { piModel     :: Device
  , piUnitPrice :: Money
  , piAmount    :: Money
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data SaleTerms = SaleTerms
  { stClient      :: DirectoryEntry ContactDetails
  , stLines       :: NonEmpty PricedItem
  , stTotalAmount :: Money
  , stCanCancel   :: Bool
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data OrderItem = OrderItem
  { oiModelCode :: Text
  , oiQuantity  :: Int
  , oiUnitPrice :: Money
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data NewOrder = NewOrder
  { noClient :: Text
  , noDueOn  :: Day
  , noLines  :: NonEmpty OrderItem
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Pause = Pause
  { pReason :: Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)
