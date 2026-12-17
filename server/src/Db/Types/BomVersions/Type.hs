{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.BomVersions.Type where

import           Data.Int                   (Int32)

import           Db.Types.Common
import           Db.Types.DeviceModels.Type (DeviceModel)

import           GHC.Generics

import qualified Generics.SOP               as SOP


data BomVersion = BomVersion
  { id         :: Id BomVersion
  , model_id   :: Id DeviceModel
  , version_no :: Int32
  , released   :: Bool
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
