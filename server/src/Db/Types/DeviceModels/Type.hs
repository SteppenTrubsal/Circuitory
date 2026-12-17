{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.DeviceModels.Type where

import           Data.Text       (Text)

import           Db.Types.Common

import           GHC.Generics

import qualified Generics.SOP    as SOP


data DeviceModel = DeviceModel
  { id          :: Id DeviceModel
  , code        :: Text
  , name        :: Text
  , description :: Maybe Text
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
