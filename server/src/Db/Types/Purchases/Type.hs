{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.Purchases.Type where

import           Data.Time               (Day)

import           Db.Types.Common
import           Db.Types.Enums          (PurchaseStatus)
import           Db.Types.Employees.Type (Employee)
import           Db.Types.Suppliers.Type (Supplier)

import           GHC.Generics

import qualified Generics.SOP            as SOP


data Purchase = Purchase
  { id          :: Id Purchase
  , supplier_id :: Id Supplier
  , manager_id  :: Id Employee
  , created_on  :: Day
  , expected_on :: Day
  , status      :: PurchaseStatus
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
