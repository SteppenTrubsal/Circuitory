{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE TypeOperators      #-}
{-# LANGUAGE DataKinds          #-}
{-# LANGUAGE DeriveGeneric      #-}
module Core.Api.Root.Auth where

import           Core.Api.Root.Auth.Admin
import           Core.Api.Root.Auth.Assembler
import           Core.Api.Root.Auth.Leader
import           Core.Api.Root.Auth.Order
import           Core.Api.Root.Auth.Quality
import           Core.Api.Root.Auth.Sales
import           Core.Api.Root.Auth.Session
import           Core.Api.Root.Auth.Warehouse

import           GHC.Generics

import           Servant.API

data AuthApi mode = AuthApi
  { admin     :: mode :- "admin" :> NamedRoutes AdminApi
  , assembler :: mode :- "assembler" :> NamedRoutes AssemblerApi
  , leader    :: mode :- "leader" :> NamedRoutes LeadApi
  , order     :: mode :- "order" :> NamedRoutes OrderApi
  , quality   :: mode :- "quality" :> NamedRoutes QualityApi
  , sales     :: mode :- "sales" :> NamedRoutes SalesApi
  , session   :: mode :- "session" :> NamedRoutes SessionApi
  , warehouse :: mode :- "warehouse" :> NamedRoutes WarehouseApi
  }
  deriving stock (Generic)
