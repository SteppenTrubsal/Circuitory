{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE TypeOperators #-}
module Core.Api.Root.Auth.Sales.Order where

import           Data.Int       (Int64)

import           GHC.Generics   (Generic)

import           Protocol
import           Protocol.Sales

import           Servant.API

data SalesOrderApi mode = SalesOrderApi
  { placeOrder  :: mode :- ReqBody '[JSON] NewOrder :> PostCreated '[JSON] Created
  , getTerms    :: mode :- Capture "number" Int64 :> Get '[JSON] SaleTerms
  , pauseOrder  :: mode :- Capture "number" Int64 :> "pause" :> ReqBody '[JSON] Pause :> PostNoContent
  , cancelOrder :: mode :- Capture "number" Int64 :> "cancel" :> PostNoContent
  }
  deriving (Generic)
