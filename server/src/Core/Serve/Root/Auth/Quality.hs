module Core.Serve.Root.Auth.Quality where

import           Core.Api.Root.Auth.Quality
import           Core.App.Core
import           Core.App.Root.Auth.Quality
import           Core.Serve.Actions

import qualified Db.Advanced.Production     as D
import           Db.Types.Common
import qualified Db.Types.QualityChecks     as Q

import qualified Logic                      as L

import           Servant.API
import           Servant.Server

serveQuality :: ServerT (NamedRoutes QualityApi) AppQuality
serveQuality = QualityApi
  { queue = L.queue <$> db D.batches
  , target = \kind n -> do
      key <- workKey kind n
      db (D.work key) >>= validated . L.checkTarget
  , check = \kind n input -> do
      key <- workKey kind n
      inspector <- actor auth
      L.created . Q.id <$> change (D.work key) (L.check inspector input)
        (\(job, repair, result) -> Q.recordCheck job repair result)
  , history = L.checkHistory <$> zone <*> db D.batches
  , report = \n -> L.checkReport <$> zone <*> db (D.inspectionById $ Id n)
  }
