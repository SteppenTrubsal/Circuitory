{-# LANGUAGE DeriveGeneric  #-}
{-# LANGUAGE DeriveAnyClass #-}
{- HLINT ignore "Use newtype instead of data" -}
module Protocol.Catalog where

import           Data.Aeson   (FromJSON, ToJSON)
import           Data.Text    (Text)

import           GHC.Generics (Generic)

import           Protocol


data UnitChoice = UnitChoice
  { ucCode :: Text
  , ucName :: Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Part = Part
  { pSku        :: Text
  , pName       :: Text
  , pUnitCode   :: Text
  , pUnitName   :: Text
  , pUnitLocked :: Bool
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data ModelChoice = ModelChoice
  { mcCode           :: Text
  , mcName           :: Text
  , mcHasReleasedBom :: Bool
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data DeviceSummary = DeviceSummary
  { dsCode   :: Text
  , dsName   :: Text
  , dsDesc   :: Maybe Text
  , dsLatest :: Maybe Int
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data BomItem = BomItem
  { biSku  :: Text
  , biName :: Text
  , biUnit :: Text
  , biQty  :: Quantity
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Version = Version
  { vVersionNo :: Int
  , vReleased  :: Bool
  , vItems     :: [BomItem]
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data DeviceDetail = DeviceDetail
  { ddCode     :: Text
  , ddName     :: Text
  , ddDesc     :: Maybe Text
  , ddVersions :: [Version]
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data PartInput = PartInput
  { piSku      :: Text
  , piName     :: Text
  , piUnitCode :: Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data ModelInput = ModelInput
  { miCode     :: Text
  , miName     :: Text
  , miUnitCode :: Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data NewVersion = NewVersion
  { nvVersionNo :: Int
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Norm = Norm
  { nSku :: Text
  , nQty :: Quantity
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Composition = Composition
  { cItems :: [Norm]
  }
  deriving (Eq, Generic, FromJSON, ToJSON)
