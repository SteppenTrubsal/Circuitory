{-# LANGUAGE OverloadedStrings #-}
module Core.Serve.Root.Auth.Warehouse where

import           Core.Api.Root.Auth.Warehouse
import           Core.App.Core
import           Core.App.Root.Auth.Warehouse
import           Core.Serve.Actions

import qualified Db.Advanced.Production       as D
import qualified Db.Advanced.Purchase         as Buy
import qualified Db.Advanced.Sales            as Sales
import qualified Db.Advanced.Warehouse        as W
import           Db.Types.Common
import qualified Db.Types.ComponentMovements  as CM
import           Db.Types.Enums

import qualified Logic                        as L

import           Protocol.Warehouse           (StockResponse (..))

import           Servant.API
import           Servant.Server

serveWarehouse :: ServerT (NamedRoutes WarehouseApi) AppWarehouse
serveWarehouse = WarehouseApi
  { supplies = L.supplies <$> db Buy.purchases
  , materials = L.issueLines <$> db W.materials
  , acceptance = L.acceptance <$> db D.batches
  , shipping = L.shipping <$> db Sales.sales
  , stock = \category -> case category of
      "components" -> ComponentBalances . L.componentStock <$> db W.componentStock
      "products"   -> ProductBalances . L.productStock <$> db W.productStock
      _            -> validated $ L.invalid "Неизвестный вид остатков"
  , history = \category orderNumber sku model -> do
      tz <- zone
      case category of
        "components" -> L.componentHistory tz (Id <$> orderNumber) sku <$> db W.componentHistory
        "products"   -> L.productHistory tz (Id <$> orderNumber) model <$> db W.productHistory
        _            -> validated $ L.invalid "Неизвестный вид журнала"
  , receive = \n input -> do
      worker <- actor auth
      L.created <$> change (Buy.purchase $ Id n) (L.receive worker input) (Buy.receive $ Id n)
  , issue = move ComponentIssue CM.issueComponents
  , returnParts = move ComponentReturn CM.returnComponents
  , accept = \n -> do
      worker <- actor auth
      L.created <$> change (D.inspectionById $ Id n) L.accept (W.accept L.recalculate worker)
  , ship = \n input -> do
      worker <- actor auth
      L.created <$> change (Sales.sale $ Id n) (L.ship input) (W.ship L.recalculate worker $ Id n)
  }
  where
    move op save kind n input = do
      key <- workKey kind n
      worker <- actor auth
      L.created . CM.id <$> change (W.transfer key) (L.transfer op worker input) (uncurry save)
