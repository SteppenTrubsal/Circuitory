{-# LANGUAGE TypeApplications #-}
module Core.Serve.Root.Auth.Leader where

import           Core.Api.Root.Auth.Leader
import           Core.Api.Root.Auth.Leader.Order
import           Core.App.Root.Auth.Leader
import           Core.App.Root.Auth.Leader.Order
import           Core.Serve.Root.Auth.Leader.Order
import           Core.Union

import           Data.Proxy

import           Servant.API
import           Servant.Server


serveLeader :: ServerT (NamedRoutes LeadApi) AppLeader
serveLeader = LeadApi
  { lOrder =  mount (Proxy @(NamedRoutes LeadOrderApi)) LOrderEnv serveLOrder
  }
