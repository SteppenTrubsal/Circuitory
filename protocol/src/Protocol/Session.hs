{-# LANGUAGE DeriveGeneric   #-}
{-# LANGUAGE DeriveAnyClass  #-}
{-# LANGUAGE TemplateHaskell #-}
module Protocol.Session where

import           Control.Lens

import           Data.Aeson    (FromJSON, ToJSON)
import           Data.Set      (Set)
import           Data.Text     (Text)

import           GHC.Generics  (Generic)

import           Protocol.Code (Role)

data Me = Me
  { _mName      :: Text
  , _mRoleCodes :: Set Role
  }
  deriving (Eq, Generic, FromJSON, ToJSON)
makeLenses ''Me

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
