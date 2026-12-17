{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.PurchaseLines.Type where

import           Data.Scientific          (Scientific)

import           Db.Types.Common
import           Db.Types.Components.Type (Component)
import           Db.Types.Purchases.Type  (Purchase)

import           GHC.Generics

import qualified Generics.SOP             as SOP


data PurchaseLine = PurchaseLine
  { id           :: Id PurchaseLine
  , purchase_id  :: Id Purchase
  , component_id :: Id Component
  , quantity     :: Scientific
  , unit_price   :: Scientific
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
