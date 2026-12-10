{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.UserAccounts.Type where

import           Data.ByteString         (ByteString)
import           Data.Text               (Text)

import           Db.Types.Common
import           Db.Types.Employees.Type (Employee)

import           GHC.Generics

import qualified Generics.SOP            as SOP


data UserAccount = UserAccount
  { employee_id   :: Id Employee
  , username      :: Text
  , password_salt :: ByteString
  , password_hash :: ByteString
  , enabled       :: Bool
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
