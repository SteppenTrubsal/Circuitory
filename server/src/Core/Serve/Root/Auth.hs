{-# LANGUAGE TypeApplications #-}
module Core.Serve.Root.Auth where

import           Core.Api.Root.Auth
import           Core.Api.Root.Auth.Admin
import           Core.Api.Root.Auth.Assembler
import           Core.Api.Root.Auth.Leader
import           Core.Api.Root.Auth.Order
import           Core.Api.Root.Auth.Sales
import           Core.Api.Root.Auth.Session
import           Core.App.Root.Auth
import           Core.App.Root.Auth.Admin
import           Core.App.Root.Auth.Assembler
import           Core.App.Root.Auth.Leader
import           Core.App.Root.Auth.Order
import           Core.App.Root.Auth.Sales
import           Core.App.Root.Auth.Session
import           Core.Serve.Root.Auth.Admin
import           Core.Serve.Root.Auth.Assembler
import           Core.Serve.Root.Auth.Leader
import           Core.Serve.Root.Auth.Order
import           Core.Serve.Root.Auth.Sales
import           Core.Serve.Root.Auth.Session
import           Core.Union

import           Data.Proxy

import           Servant.API
import           Servant.Server


serveAuth :: ServerT (NamedRoutes AuthApi) AppAuth
serveAuth = AuthApi
  { admin     = mount (Proxy @(NamedRoutes AdminApi))     AdminEnv     serveAdmin
  , assembler = mount (Proxy @(NamedRoutes AssemblerApi)) AssemblerEnv serveAssembler
  , leader    = mount (Proxy @(NamedRoutes LeadApi))      LeaderEnv    serveLeader
  , order     = mount (Proxy @(NamedRoutes OrderApi))     OrderEnv     serveOrder
  , sales     = mount (Proxy @(NamedRoutes SalesApi))     SalesEnv     serveSales
  , session   = mount (Proxy @(NamedRoutes SessionApi))   SessionEnv   serveSession
  }
