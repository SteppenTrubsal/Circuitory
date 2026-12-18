module Core.Serve.Root.Auth.Order where

import           Core.Api.Root.Auth.Order
import           Core.App.Core
import           Core.App.Root.Auth.Order
import           Core.Serve.Actions

import qualified Db.Advanced.Sales        as D
import           Db.Types.Common

import qualified Logic                    as L

import           Servant.API
import           Servant.Server

serveOrder :: ServerT (NamedRoutes OrderApi) AppOrder
serveOrder = OrderApi
  { listOrders = L.orderList <$> today <*> db D.sales
  , getOrder = \n -> L.order <$> today <*> db (D.sale $ Id n)
  }
