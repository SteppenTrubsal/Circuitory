{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE TypeOperators #-}
module Core.Api.Root.Auth.Sales where

import           Core.Api.Root.Auth.Sales.Order

import           Data.Int                       (Int64)
import           Data.Text                      (Text)

import           GHC.Generics                   (Generic)

import           Protocol
import           Protocol.Catalog
import           Protocol.Purchase

import           Servant.API

data SalesApi mode = SalesApi
  { sOrder         :: mode :- "order" :> NamedRoutes SalesOrderApi
  , listClients    :: mode :- "client" :> Get '[JSON] [DirectoryEntry ContactDetails]
  , addClient      :: mode :- "client" :> ReqBody '[JSON] ContactDetails :> PostCreated '[JSON] SavedEntry
  , editClient     :: mode :- "client" :> Capture "entry" Text :> ReqBody '[JSON] ContactDetails :> PutNoContent
  , listSuppliers  :: mode :- "supplier" :> Get '[JSON] [DirectoryEntry ContactDetails]
  , addSupplier    :: mode :- "supplier" :> ReqBody '[JSON] ContactDetails :> PostCreated '[JSON] SavedEntry
  , editSupplier   :: mode :- "supplier" :> Capture "entry" Text :> ReqBody '[JSON] ContactDetails :> PutNoContent
  , listModels     :: mode :- "model" :> Get '[JSON] [ModelChoice]
  , listComponents :: mode :- "component" :> Get '[JSON] [Item]
  , getNeeds       :: mode :- "needs" :> Get '[JSON] Needs
  , listPurchases  :: mode :- "purchase" :> Get '[JSON] [PurchaseSummary]
  , placePurchase  :: mode :- "purchase" :> ReqBody '[JSON] NewPurchase :> PostCreated '[JSON] Created
  , getPurchase    :: mode :- "purchase" :> Capture "number" Int64 :> Get '[JSON] Purchase
  , cancelPurchase :: mode :- "purchase" :> Capture "number" Int64 :> "cancel" :> PostNoContent
  }
  deriving (Generic)
