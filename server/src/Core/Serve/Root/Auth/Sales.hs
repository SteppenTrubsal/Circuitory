{-# LANGUAGE TypeApplications #-}
module Core.Serve.Root.Auth.Sales where

import           Core.Api.Root.Auth.Sales
import           Core.Api.Root.Auth.Sales.Order
import           Core.App.Core
import           Core.App.Root.Auth.Sales
import           Core.App.Root.Auth.Sales.Order
import           Core.Serve.Actions
import           Core.Serve.Root.Auth.Sales.Order
import           Core.Union

import           Data.Proxy

import qualified Db.Advanced.Catalog              as Catalog
import qualified Db.Advanced.Purchase             as Buy
import qualified Db.Advanced.Warehouse            as Warehouse
import qualified Db.Types.Clients                 as C
import           Db.Types.Common
import qualified Db.Types.Components              as Part
import qualified Db.Types.Purchases               as P
import qualified Db.Types.Suppliers               as S

import qualified Logic                            as L

import           Protocol                         (SavedEntry (..))

import           Servant.API
import           Servant.Server

serveSales :: ServerT (NamedRoutes SalesApi) AppSales
serveSales = SalesApi
  { sOrder = mount (Proxy @(NamedRoutes SalesOrderApi)) SOrderEnv serveSOrder
  , listClients = map L.client <$> db C.listClients
  , addClient = saveClient C.createClient
  , editClient = \raw input -> do
      key <- validated (L.entryId raw)
      done $ saveClient (C.updateClient key) input
  , listSuppliers = map L.supplier <$> db S.listSuppliers
  , addSupplier = saveSupplier S.createSupplier
  , editSupplier = \raw input -> do
      key <- validated (L.entryId raw)
      done $ saveSupplier (S.updateSupplier key) input
  , listModels = L.modelChoices <$> db Catalog.modelDirectory
  , listComponents = map L.item <$> db Catalog.parts
  , getNeeds = L.needs <$> db Warehouse.needs
  , listPurchases = L.purchaseList <$> today <*> db Buy.purchases
  , placePurchase = \input -> do
      day <- today
      manager <- actor auth
      L.created <$> change Part.listComponents (L.newPurchase day manager input) Buy.create
  , getPurchase = \n -> L.purchase <$> zone <*> db (Buy.card $ Id n)
  , cancelPurchase = \n -> done $ change (Buy.purchase $ Id n) L.cancelPurchase (P.setPurchaseStatus $ Id n)
  }
  where
    saveClient save input = do
      details <- validated (L.contact input)
      SavedEntry . L.handle . C.id <$> db (save details)
    saveSupplier save input = do
      details <- validated (L.contact input)
      SavedEntry . L.handle . S.id <$> db (save details)
