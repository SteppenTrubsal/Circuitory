{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.Employees.Type where

import           Data.Text       (Text)

import           Db.Types.Common

import           GHC.Generics

import qualified Generics.SOP    as SOP


data Employee = Employee
  { id        :: Id Employee
  , full_name :: Text
  , phone     :: Maybe Text
  , position  :: Text
  , active    :: Bool
  , login     :: Text
  , password  :: Text
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
