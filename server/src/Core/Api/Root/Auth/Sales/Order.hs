{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE TypeOperators      #-}
module Core.Api.Root.Auth.Sales.Order where

import           GHC.Generics

import           Servant.API

data SalesOrderApi mode = SalesOrderApi
  { pending :: mode :- EmptyAPI
  }
  deriving stock (Generic)
