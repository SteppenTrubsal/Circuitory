{-# LANGUAGE TypeApplications #-}
module Core.Serve.Root.Auth.Sales where

import           Core.Api.Root.Auth.Sales
import           Core.Api.Root.Auth.Sales.Order
import           Core.App.Root.Auth.Sales
import           Core.App.Root.Auth.Sales.Order
import           Core.Serve.Root.Auth.Sales.Order
import           Core.Union

import           Data.Proxy

import           Servant.API
import           Servant.Server

serveSales :: ServerT (NamedRoutes SalesApi) AppSales
serveSales = SalesApi
  { sOrder = mount (Proxy @(NamedRoutes SalesOrderApi)) SOrderEnv serveSOrder
  }
