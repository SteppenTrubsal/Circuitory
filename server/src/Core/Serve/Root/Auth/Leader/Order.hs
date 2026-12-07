module Core.Serve.Root.Auth.Leader.Order where

import           Core.Api.Root.Auth.Leader.Order
import           Core.App.Root.Auth.Leader.Order

import           Servant.API
import           Servant.Server


serveLOrder :: ServerT (NamedRoutes LeadOrderApi) AppLOrder
serveLOrder = LeadOrderApi emptyServer
