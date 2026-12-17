{-# LANGUAGE DeriveGeneric  #-}
{-# LANGUAGE DeriveAnyClass #-}
{- HLINT ignore "Use newtype instead of data" -}
module Protocol.Employee where

import           Data.Aeson   (FromJSON, ToJSON)
import           Data.Set     (Set)
import           Data.Text    (Text)

import           GHC.Generics (Generic)

import           Protocol


data Account = Account
  { aUsername :: Text
  , aEnabled  :: Bool
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Employee = Employee
  { eFullName  :: Text
  , ePosition  :: Text
  , ePhone     :: Maybe Text
  , eActive    :: Bool
  , eAccount   :: Maybe Account
  , eRoleCodes :: Set Role
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data RoleChoice = RoleChoice
  { rcCode :: Role
  , rcName :: Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data EmployeeInput = EmployeeInput
  { eiFullName :: Text
  , eiPosition :: Text
  , eiPhone    :: Maybe Text
  , eiActive   :: Bool
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Access = Access
  { accessEnabled :: Bool
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Roles = Roles
  { rRoleCodes :: Set Role
  }
  deriving (Eq, Generic, FromJSON, ToJSON)
