{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.OrderLines.Type where

import           Data.Int                     (Int32)
import           Data.Scientific              (Scientific)

import           Db.Types.Common
import           Db.Types.CustomerOrders.Type (CustomerOrder)
import           Db.Types.DeviceModels.Type   (DeviceModel)

import           GHC.Generics

import qualified Generics.SOP                 as SOP


data OrderLine = OrderLine
  { id         :: Id OrderLine
  , order_id   :: Id CustomerOrder
  , model_id   :: Id DeviceModel
  , quantity   :: Int32
  , unit_price :: Scientific
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
