module Core.Serve.Root.Auth.Assembler.Assignment where

import           Control.Monad                           (void)
import           Control.Monad.IO.Class

import           Core.Api.Root.Auth.Assembler.Assignment
import           Core.App.Core
import           Core.App.Root.Auth.Assembler            (auth)
import           Core.App.Root.Auth.Assembler.Assignment
import           Core.Serve.Actions

import           Data.Time                               (getCurrentTime)

import qualified Db.Advanced.Production                  as D
import           Db.Types.Common
import qualified Db.Types.ProductionJobs                 as J
import qualified Db.Types.ReworkJobs                     as R

import qualified Logic                                   as L

import           Servant.API
import           Servant.Server

serveAssignment :: ServerT (NamedRoutes AssignmentApi) AppAssignment
serveAssignment = AssignmentApi
  { listAssignments = L.assignments <$> owner <*> db D.batches
  , getAssignment = \kind n -> do
      key <- workKey kind n
      worker <- owner
      db (D.work key) >>= validated . L.assignment worker
  , startWork = \kind n -> do
      key <- workKey kind n
      worker <- owner
      now <- liftIO getCurrentTime
      done $ change (D.work key) (L.start worker) $
        either (void . flip J.startJob now) (void . flip R.startRework now)
  , finishJob = \n input -> do
      worker <- owner
      done $ change (D.batch $ Id n) (L.finishJob worker input) (J.recordOutput $ Id n)
  , finishRework = \n -> do
      worker <- owner
      now <- liftIO getCurrentTime
      done $ change (D.work $ Right $ Id n) (L.finishRepair worker) (flip R.finishRework now)
  }
  where owner = actor (auth . assembler)
