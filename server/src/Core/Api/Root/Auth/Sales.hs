{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE TypeOperators      #-}
{-# LANGUAGE DataKinds          #-}
{-# LANGUAGE DeriveGeneric      #-}
module Core.Api.Root.Auth.Sales where

import           Core.Api.Root.Auth.Sales.Order

import           GHC.Generics

import           Servant.API

data SalesApi mode = SalesApi
  { sOrder :: mode :- "order" :> NamedRoutes SalesOrderApi
  }
  deriving stock (Generic)
