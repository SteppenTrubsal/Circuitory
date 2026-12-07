module Core.Serve.Root.Auth.Order where

import           Core.Api.Root.Auth.Order
import           Core.App.Root.Auth.Order

import           Servant.API
import           Servant.Server


serveOrder :: ServerT (NamedRoutes OrderApi) AppOrder
serveOrder = OrderApi emptyServer
