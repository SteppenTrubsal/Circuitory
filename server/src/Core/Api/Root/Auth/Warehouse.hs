{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE TypeOperators #-}
module Core.Api.Root.Auth.Warehouse where

import           Data.Int           (Int64)
import           Data.Text          (Text)

import           GHC.Generics       (Generic)

import           Protocol
import           Protocol.Warehouse

import           Servant.API

data WarehouseApi mode = WarehouseApi
  { supplies    :: mode :- "supplies" :> Get '[JSON] [Supply]
  , materials   :: mode :- "materials" :> Get '[JSON] [IssueLine]
  , acceptance  :: mode :- "acceptance" :> Get '[JSON] [Acceptance]
  , shipping    :: mode :- "shipping" :> Get '[JSON] [Shipment]
  , stock       :: mode :- "stock" :> QueryParam' '[Required, Strict] "type" Text :> Get '[JSON] StockResponse
  , history     :: mode :- "history" :> QueryParam' '[Required, Strict] "type" Text :> QueryParam "orderNumber" Int64 :> QueryParam "sku" Text :> QueryParam "model" Text :> Get '[JSON] [Movement]
  , receive     :: mode :- "purchase" :> Capture "number" Int64 :> "receive" :> ReqBody '[JSON] Transfer :> PostCreated '[JSON] Created
  , issue       :: mode :- Capture "kind" Text :> Capture "number" Int64 :> "issue" :> ReqBody '[JSON] Transfer :> PostCreated '[JSON] Created
  , returnParts :: mode :- Capture "kind" Text :> Capture "number" Int64 :> "return" :> ReqBody '[JSON] Transfer :> PostCreated '[JSON] Created
  , accept      :: mode :- "check" :> Capture "number" Int64 :> "accept" :> PostCreated '[JSON] Created
  , ship        :: mode :- "order" :> Capture "number" Int64 :> "ship" :> ReqBody '[JSON] Dispatch :> PostCreated '[JSON] Created
  }
  deriving (Generic)
