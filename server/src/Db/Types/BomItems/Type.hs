{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.BomItems.Type where

import           Data.Scientific           (Scientific)

import           Db.Types.Common
import           Db.Types.BomVersions.Type (BomVersion)
import           Db.Types.Components.Type  (Component)

import           GHC.Generics

import qualified Generics.SOP              as SOP


data BomItem = BomItem
  { bom_id       :: Id BomVersion
  , component_id :: Id Component
  , quantity     :: Scientific
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
