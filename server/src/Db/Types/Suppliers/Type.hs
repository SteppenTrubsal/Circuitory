{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.Suppliers.Type where

import           Data.Text       (Text)

import           Db.Types.Common

import           GHC.Generics

import qualified Generics.SOP    as SOP


data Supplier = Supplier
  { id    :: Id Supplier
  , name  :: Text
  , phone :: Text
  , email :: Maybe Text
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
