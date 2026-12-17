{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.Components.Type where

import           Data.Text       (Text)

import           Db.Types.Common

import           GHC.Generics

import qualified Generics.SOP    as SOP


data Component = Component
  { id        :: Id Component
  , sku       :: Text
  , name      :: Text
  , unit_code :: Text
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
