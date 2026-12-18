{-# LANGUAGE TypeApplications #-}
module Core.Serve.Root.Auth where

import           Core.Api.Root.Auth
import           Core.Api.Root.Auth.Admin
import           Core.Api.Root.Auth.Assembler
import           Core.Api.Root.Auth.Leader
import           Core.Api.Root.Auth.Order
import           Core.Api.Root.Auth.Quality
import           Core.Api.Root.Auth.Sales
import           Core.Api.Root.Auth.Session
import           Core.Api.Root.Auth.Warehouse
import           Core.App.Root.Auth
import           Core.App.Root.Auth.Admin
import           Core.App.Root.Auth.Assembler
import           Core.App.Root.Auth.Leader
import           Core.App.Root.Auth.Order
import           Core.App.Root.Auth.Quality
import           Core.App.Root.Auth.Sales
import           Core.App.Root.Auth.Session
import           Core.App.Root.Auth.Warehouse
import           Core.Auth.Grant
import           Core.Serve.Root.Auth.Admin
import           Core.Serve.Root.Auth.Assembler
import           Core.Serve.Root.Auth.Leader
import           Core.Serve.Root.Auth.Order
import           Core.Serve.Root.Auth.Quality
import           Core.Serve.Root.Auth.Sales
import           Core.Serve.Root.Auth.Session
import           Core.Serve.Root.Auth.Warehouse
import           Core.Union

import           Data.Proxy

import           Servant.API
import           Servant.Server


serveAuth :: ServerT (NamedRoutes AuthApi) AppAuth
serveAuth = AuthApi
  { admin     = enter (Proxy @(NamedRoutes AdminApi))     (guarded AdminEnv)      serveAdmin
  , assembler = enter (Proxy @(NamedRoutes AssemblerApi)) (guarded AssemblerEnv)  serveAssembler
  , leader    = enter (Proxy @(NamedRoutes LeadApi))      (guarded LeaderEnv)     serveLeader
  , order     = mount (Proxy @(NamedRoutes OrderApi))     OrderEnv                serveOrder
  , quality   = enter (Proxy @(NamedRoutes QualityApi))   (guarded QualityEnv)    serveQuality
  , sales     = enter (Proxy @(NamedRoutes SalesApi))     (guarded SalesEnv)      serveSales
  , session   = mount (Proxy @(NamedRoutes SessionApi))   SessionEnv              serveSession
  , warehouse = enter (Proxy @(NamedRoutes WarehouseApi)) (guarded WarehouseEnv)  serveWarehouse
  }
