{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Core.Auth.Type.JSON where

import           Core.Auth.Type.Role.Code
import           Core.Auth.Type.User

import           Data.Aeson.Types
import           Data.Int                 (Int64)
import qualified Data.Set                 as S
import           Data.Text                (Text)

import           Db.Types.Common

import           GHC.Generics


data Credentials = Credentials
  { username :: Text
  , password :: Text
  }
  deriving stock (Generic)
  deriving anyclass (FromJSON)

data PasswordChange = PasswordChange
  { oldPassword :: Text
  , newPassword :: Text
  }
  deriving stock (Generic)
  deriving anyclass (FromJSON)

data Me = Me
  { employee  :: Int64
  , name      :: Text
  , roleCodes :: [Text]
  }
  deriving stock (Generic)
  deriving anyclass (FromJSON)

toMe :: User -> Me
toMe u =
  Me
    (unId $ userId u)
    (fullName u)
    (map roleCode $ S.toList $ roles u)
