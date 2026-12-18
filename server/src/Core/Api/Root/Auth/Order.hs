{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE TypeOperators #-}
module Core.Api.Root.Auth.Order where

import           Data.Int       (Int64)

import           GHC.Generics   (Generic)

import           Protocol.Sales

import           Servant.API

data OrderApi mode = OrderApi
  { listOrders :: mode :- Get '[JSON] [OrderSummary]
  , getOrder   :: mode :- Capture "number" Int64 :> Get '[JSON] Order
  }
  deriving (Generic)
