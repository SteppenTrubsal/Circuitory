{-# LANGUAGE DeriveGeneric  #-}
{-# LANGUAGE DeriveAnyClass #-}
module Protocol.Session where

import           Data.Aeson    (FromJSON, ToJSON)
import           Data.Set      (Set)
import           Data.Text     (Text)

import           GHC.Generics  (Generic)

import           Protocol.Code (Role)

data Me = Me
  { mName      :: Text
  , mRoleCodes :: Set Role
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data Credentials = Credentials
  { cUsername :: Text
  , cPassword :: Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)

data PasswordChange = PasswordChange
  { pcOldPassword :: Text
  , pcNewPassword :: Text
  }
  deriving (Eq, Generic, FromJSON, ToJSON)
