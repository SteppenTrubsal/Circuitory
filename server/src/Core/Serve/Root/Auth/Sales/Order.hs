module Core.Serve.Root.Auth.Sales.Order where

import           Core.Api.Root.Auth.Sales.Order
import           Core.App.Core
import           Core.App.Root.Auth.Sales       (auth)
import           Core.App.Root.Auth.Sales.Order
import           Core.Serve.Actions

import qualified Db.Advanced.Sales              as D
import           Db.Types.Common
import qualified Db.Types.DeviceModels          as M

import qualified Logic                          as L

import           Servant.API
import           Servant.Server

serveSOrder :: ServerT (NamedRoutes SalesOrderApi) AppSOrder
serveSOrder = SalesOrderApi
  { placeOrder = \input -> do
      manager <- actor (auth . sales)
      day <- today
      L.created <$> change M.listModels (L.newOrder day manager input) D.create
  , getTerms = \n -> L.terms <$> db (D.sale $ Id n)
  , pauseOrder = \n input -> update n (L.pauseOrder input)
  , cancelOrder = \n -> update n L.cancelOrder
  }
  where
    update n rule = done $ change (D.sale $ Id n) rule (D.changeStatus $ Id n)
