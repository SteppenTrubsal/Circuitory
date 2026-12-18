{-# LANGUAGE DataKinds #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TypeApplications #-}
module Db.Advanced.Purchase where

import           Control.Monad (void)
import           Data.List.NonEmpty (NonEmpty)
import           Data.Scientific (Scientific)

import           Db.Advanced.Catalog
import           Db.Advanced.Common
import           Db.Interface
import           Db.Interface.Actions
import           Db.Types.Common
import qualified Db.Types.ComponentMovements as CM
import           Db.Types.Components (Component)
import qualified Db.Types.Employees as E
import           Db.Types.Enums
import qualified Db.Types.PurchaseLines as L
import qualified Db.Types.Purchases as P
import qualified Db.Types.Suppliers as S
import qualified Db.Types.Views as V
import           Db.Utility
import           Squeal.PostgreSQL

data Supply = Supply
  { line :: L.PurchaseLine
  , component :: Part
  , received :: Scientific
  , remaining :: Scientific
  }

data Purchase = Purchase
  { header :: P.Purchase
  , supplier :: S.Supplier
  , manager :: E.Employee
  , supplies :: NonEmpty Supply
  }

type Receipt = (CM.ComponentMovement, E.Employee)

purchaseLines :: DbAct [L.PurchaseLine]
purchaseLines = readTable #purchase_lines id ()

purchases :: DbAct [Purchase]
purchases = do
  docs <- P.listPurchases
  partners <- indexBy S.id <$> S.listSuppliers
  staff <- indexBy E.id <$> E.listEmployees
  items <- groupByKey L.purchase_id <$> purchaseLines
  catalog <- indexBy partId <$> parts
  progress <- indexBy V.purchase_line_id <$> rows (query $ select Star $
    from (view (relation #purchase_line_progress))) ()
  let make p = do
        partner <- lookupRow "Поставщик" (partners $ P.supplier_id p)
        worker <- lookupRow "Менеджер" (staff $ P.manager_id p)
        assemble p partner worker catalog progress (items $ P.id p)
  traverse make docs

assemble :: P.Purchase -> S.Supplier -> E.Employee
         -> (Id Component -> Maybe Part) -> (Id L.PurchaseLine -> Maybe V.PurchaseLineProgress)
         -> [L.PurchaseLine] -> DbAct Purchase
assemble p partner worker catalog progress items = do
  let supply l = do
        part <- lookupRow "Компонент" (catalog $ L.component_id l)
        V.PurchaseLineProgress _ _ qty rest <- lookupRow "Строка закупки" (progress $ L.id l)
        pure (Supply l part qty rest)
  Purchase p partner worker <$> (documentLines items >>= traverse supply)

purchase :: Id P.Purchase -> DbAct Purchase
purchase key = do
  p <- require "Закупка" $ P.getPurchase key
  partner <- require "Поставщик" $ S.getSupplier (P.supplier_id p)
  worker <- require "Менеджер" $ E.getEmployee (P.manager_id p)
  catalog <- indexBy partId <$> parts
  progress <- indexBy V.purchase_line_id <$> rows (query $ select (DotStar #s) $
    where_ (#l ! #purchase_id .== param @1) $ from $
    view (#electronics ! #purchase_line_progress `as` #s)
      & innerJoin (table (#electronics ! #purchase_lines `as` #l)) (#l ! #id .== #s ! #purchase_line_id)) (Only key)
  L.purchaseLines key >>= assemble p partner worker catalog progress

card :: Id P.Purchase -> DbAct (Purchase, [Receipt])
card key = do
  p <- purchase key
  staff <- indexBy E.id <$> E.listEmployees
  movements <- rows (query $ select (DotStar #m) $ orderBy [Desc (#m ! #occurred_at)] $
    where_ (#l ! #purchase_id .== param @1) $ from $
    table (#electronics ! #component_movements `as` #m)
      & innerJoin (table (#electronics ! #purchase_lines `as` #l)) (#l ! #id .== #m ! #purchase_line_id)) (Only key)
  let receipt m = (,) m <$> lookupRow "Кладовщик" (staff $ CM.storekeeper_id m)
  (,) p <$> traverse receipt movements

create :: (P.PurchaseDetails, [P.LineDetails]) -> DbAct (Id P.Purchase)
create (details@(P.PurchaseDetails key _ _), items) = do
  _ <- require "Поставщик" (S.getSupplier key)
  P.id . fst <$> P.placePurchase details items

receive :: Id P.Purchase -> (Id L.PurchaseLine, CM.MovementDetails, PurchaseStatus)
        -> DbAct (Id CM.ComponentMovement)
receive key (position, details, status) = do
  movement <- CM.receiveComponents position details
  void (P.setPurchaseStatus key status)
  pure (CM.id movement)
