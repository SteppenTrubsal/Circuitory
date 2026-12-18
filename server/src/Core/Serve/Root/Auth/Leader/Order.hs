module Core.Serve.Root.Auth.Leader.Order where

import           Core.Api.Root.Auth.Leader.Order
import           Core.App.Core
import           Core.App.Root.Auth.Leader.Order
import           Core.Serve.Actions

import qualified Db.Advanced.Production          as D
import qualified Db.Advanced.Sales               as Sales
import           Db.Types.Common
import qualified Db.Types.ProductionJobs         as J

import qualified Logic                           as L

import           Servant.API
import           Servant.Server

serveLOrder :: ServerT (NamedRoutes LeadOrderApi) AppLOrder
serveLOrder = LeadOrderApi
  { planning = L.planning <$> db D.planning
  , positions = \n -> db (D.positions $ Id n) >>= validated . L.planningPositions
  , planJob = \n input -> do
      let key = Id n
      L.created . J.id <$> change (D.planData key) (L.plan input)
        (Sales.refresh L.recalculate key . J.createJob)
  , resumeOrder = \n -> done $ change (Sales.sale $ Id n) L.resumeOrder (Sales.changeStatus $ Id n)
  }
