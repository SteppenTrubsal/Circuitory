{-# LANGUAGE DeriveGeneric  #-}
{-# LANGUAGE DeriveAnyClass #-}
{- HLINT ignore "Use newtype instead of data" -}
module Protocol
  ( module Protocol
  , module Protocol.Code
  , module Protocol.Value
  , Day
  , DirectoryEntry(..)
  ) where

import           Data.Aeson
import           Data.Text      (Text)
import           Data.Time

import           GHC.Generics

import           Protocol.Code
import           Protocol.Value


newtype Created
  = Created { cNumber :: DocumentNumber }
  deriving (Eq, Generic, FromJSON, ToJSON)

data DirectoryEntry a = DirectoryEntry
  { deEntry   :: Text
  , deDetails :: a
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

newtype SavedEntry
  = SavedEntry { seHandle :: Text }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Device = Device
  { dCode :: Text
  , dName :: Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data ContactDetails = ContactDetails
  { cdName  :: Text
  , cdPhone :: Text
  , cdEmail :: Maybe Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Item = Item
  { iSku  :: Text
  , iName :: Text
  , iUnit :: Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)
