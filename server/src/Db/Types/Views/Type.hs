{-# LANGUAGE DuplicateRecordFields #-}
{-# LANGUAGE DerivingStrategies    #-}
{-# LANGUAGE DeriveGeneric         #-}
{-# LANGUAGE DeriveAnyClass        #-}
module Db.Types.Views.Type where

import           Data.Int                     (Int32, Int64)
import           Data.Scientific              (Scientific)

import           Db.Types.Common
import           Db.Types.Components.Type     (Component)
import           Db.Types.CustomerOrders.Type (CustomerOrder)
import           Db.Types.DeviceModels.Type   (DeviceModel)
import           Db.Types.OrderLines.Type     (OrderLine)
import           Db.Types.PurchaseLines.Type  (PurchaseLine)

import           GHC.Generics

import qualified Generics.SOP                 as SOP


data ComponentStock = ComponentStock
  { component_id :: Id Component
  , quantity     :: Scientific
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)

data OrderLineStock = OrderLineStock
  { order_line_id :: Id OrderLine
  , model_id      :: Id DeviceModel
  , ordered_qty   :: Int32
  , received_qty  :: Int64
  , shipped_qty   :: Int64
  , on_hand_qty   :: Int64
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)

data ModelStock = ModelStock
  { model_id :: Id DeviceModel
  , quantity :: Scientific
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)

data PurchaseLineProgress = PurchaseLineProgress
  { purchase_line_id :: Id PurchaseLine
  , ordered_qty      :: Scientific
  , received_qty     :: Scientific
  , remaining_qty    :: Scientific
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)

data OrderTotal = OrderTotal
  { order_id     :: Id CustomerOrder
  , total_amount :: Scientific
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
