{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE OverloadedLabels   #-}
{-# LANGUAGE TypeApplications   #-}
{-# LANGUAGE DataKinds          #-}
module Db.Types.Purchases.Query where

import           Data.Scientific              (Scientific)
import           Data.Time                    (Day)

import           Db.Interface.Type
import           Db.Types.Common
import           Db.Types.Components.Type     (Component)
import           Db.Types.Employees.Type      (Employee)
import           Db.Types.Enums               (PurchaseStatus)
import           Db.Types.PurchaseLines.Query (addPurchaseLine)
import           Db.Types.PurchaseLines.Type  (PurchaseLine)
import           Db.Types.Purchases.Type      (Purchase)
import qualified Db.Types.Purchases.Type      as Purchase
import           Db.Types.Suppliers.Type      (Supplier)
import           Db.Utility

import           Squeal.PostgreSQL


data PurchaseDetails = PurchaseDetails
  { supplier_id :: Id Supplier
  , manager_id  :: Id Employee
  , expected_on :: Day
  }
  deriving stock (Eq, Show)

data LineDetails = LineDetails
  { component_id :: Id Component
  , quantity     :: Scientific
  , unit_price   :: Scientific
  }
  deriving stock (Eq, Show)

listPurchases :: DbAct [Purchase]
listPurchases = readTable #purchases id ()

getPurchase :: Id Purchase -> DbAct (Maybe Purchase)
getPurchase = findById #purchases

-- Закупка без строк база не примет: заголовок и строки создаются в одной транзакции.
placePurchase :: PurchaseDetails -> [LineDetails] -> DbAct (Purchase, [PurchaseLine])
placePurchase details lines' = do
  purchase <- insertRow #purchases
    (Values_ (Default `as` #id
      :* Set (param @1) `as` #supplier_id
      :* Set (param @2) `as` #manager_id
      :* Default `as` #created_on
      :* Set (param @3) `as` #expected_on
      :* Default `as` #status))
    (supplier_id details, manager_id details, expected_on details)
  created <- traverse (addLine purchase) lines'
  pure (purchase, created)
  where
    addLine purchase line = addPurchaseLine (Purchase.id purchase)
      (component_id line) (quantity line) (unit_price line)

setPurchaseStatus :: Id Purchase -> PurchaseStatus -> DbAct Purchase
setPurchaseStatus purchase status = updateRow #purchases
  (Set (param @2) `as` #status) (#id .== param @1) (purchase, status)
