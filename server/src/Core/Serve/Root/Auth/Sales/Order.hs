module Core.Serve.Root.Auth.Sales.Order where

import           Core.Api.Root.Auth.Sales.Order
import           Core.App.Root.Auth.Sales.Order

import           Servant.API
import           Servant.Server


serveSOrder :: ServerT (NamedRoutes SalesOrderApi) AppSOrder
serveSOrder = SalesOrderApi emptyServer
