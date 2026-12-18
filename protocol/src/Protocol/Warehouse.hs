{-# LANGUAGE DeriveGeneric  #-}
{-# LANGUAGE DeriveAnyClass #-}
module Protocol.Warehouse where

import           Data.Aeson          (FromJSON, ToJSON(..))
import           Data.Text           (Text)

import           GHC.Generics        (Generic)

import           Protocol
import           Protocol.Production (Work)
import           Protocol.Sales      (ShippingLine)

data Supply = Supply
  { sPurchaseNumber :: DocumentNumber
  , sSupplierName   :: Text
  , sExpectedOn     :: Day
  , sComponent      :: Item
  , sOrderedQty     :: Quantity
  , sReceivedQty    :: Quantity
  , sRemainingQty   :: Quantity
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data IssueLine = IssueLine
  { ilWork         :: Work
  , ilOrderNumber  :: DocumentNumber
  , ilAssigneeName :: Text
  , ilComponent    :: Item
  , ilRequiredQty  :: Maybe Quantity
  , ilOnHand       :: Quantity
  , ilIssuedQty    :: Quantity
  , ilReturnedQty  :: Quantity
  , ilReturnLimit  :: Quantity
  , ilCanIssue     :: Bool
  , ilCanReturn    :: Bool
  , ilPauseReason  :: Maybe Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Acceptance = Acceptance
  { aCheckNumber :: DocumentNumber
  , aJobNumber   :: DocumentNumber
  , aCycleNo     :: Int
  , aOrderNumber :: DocumentNumber
  , aModel       :: Device
  , aGoodQty     :: Int
  , aPauseReason :: Maybe Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Shipment = Shipment
  { sOrderNumber :: DocumentNumber
  , sClientName  :: Text
  , sDueOn       :: Day
  , sLine        :: ShippingLine
  , sPauseReason :: Maybe Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data ComponentStock = ComponentStock
  { csComponent :: Item
  , csQuantity  :: Quantity
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data LineStock = LineStock
  { lsOderNumber :: DocumentNumber
  , lsQuantity   :: Int
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data ProductStock = ProductStock
  { psModel    :: Device
  , psQuantity :: Int
  , psLines    :: [LineStock]
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

-- Вариант ответа определяет параметр type. Клиент декодирует массив
-- сразу в выбранный тип, в том числе когда массив пуст.
data StockResponse
  = ComponentBalances [ComponentStock]
  | ProductBalances [ProductStock]
  deriving (Eq)

instance ToJSON StockResponse where
  toJSON (ComponentBalances items) = toJSON items
  toJSON (ProductBalances items) = toJSON items
  toEncoding (ComponentBalances items) = toEncoding items
  toEncoding (ProductBalances items) = toEncoding items

data StockChange
  = ReceivedParts Quantity Text
  | IssuedParts Quantity Text
  | ReturnedParts Quantity Text
  | AcceptedProducts Int
  | ShippedProducts Int
  deriving (Eq, Generic, FromJSON, ToJSON)

data Movement = Movement
  { mOccurredAt      :: Timestamp
  , mItem            :: Text
  , mChange          :: StockChange
  , mBasis           :: Text
  , mOrderNumber     :: Maybe DocumentNumber
  , mStorekeeperName :: Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Transfer = Transfer
  { tSku      :: Text
  , tQuantity :: Quantity
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Dispatch = Dispatch
  { dModelCode :: Text
  , dQuantity  :: Int
  }
  deriving (Eq, Generic, FromJSON, ToJSON)
