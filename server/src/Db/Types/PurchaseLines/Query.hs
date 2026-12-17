{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE DataKinds        #-}
module Db.Types.PurchaseLines.Query where

import           Data.Scientific             (Scientific)

import           Db.Interface.Type
import           Db.Types.Common
import           Db.Types.Components.Type    (Component)
import           Db.Types.PurchaseLines.Type (PurchaseLine)
import           Db.Types.Purchases.Type     (Purchase)
import           Db.Utility

import           Squeal.PostgreSQL


purchaseLines :: Id Purchase -> DbAct [PurchaseLine]
purchaseLines purchase = readTable #purchase_lines
  (where_ (#purchase_id .== param @1)) (Only purchase)

getPurchaseLine :: Id PurchaseLine -> DbAct (Maybe PurchaseLine)
getPurchaseLine = findById #purchase_lines

addPurchaseLine :: Id Purchase -> Id Component -> Scientific -> Scientific -> DbAct PurchaseLine
addPurchaseLine purchase component quantity price = insertRow #purchase_lines
  (Values_ (Default `as` #id
    :* Set (param @1) `as` #purchase_id
    :* Set (param @2) `as` #component_id
    :* Set (param @3) `as` #quantity
    :* Set (param @4) `as` #unit_price))
  (purchase, component, quantity, price)
