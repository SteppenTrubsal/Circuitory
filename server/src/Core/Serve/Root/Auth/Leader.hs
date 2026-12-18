{-# LANGUAGE TypeApplications #-}
module Core.Serve.Root.Auth.Leader where

import           Control.Monad.IO.Class

import           Core.Api.Root.Auth.Leader
import           Core.Api.Root.Auth.Leader.Order
import           Core.App.Core
import           Core.App.Root.Auth.Leader
import           Core.App.Root.Auth.Leader.Order
import           Core.Serve.Actions
import           Core.Serve.Root.Auth.Leader.Order
import           Core.Union

import           Data.Proxy
import           Data.Time                         (getCurrentTime)

import qualified Db.Advanced.Catalog               as C
import qualified Db.Advanced.Employee              as Staff
import qualified Db.Advanced.Production            as D
import qualified Db.Types.BomVersions              as B
import           Db.Types.Common
import qualified Db.Types.Components               as Part
import qualified Db.Types.DeviceModels             as M
import qualified Db.Types.ProductionJobs           as J
import qualified Db.Types.ReworkJobs               as R
import qualified Db.Types.Units                    as U

import qualified Logic                             as L

import           Protocol                          (SavedEntry (..))
import           Protocol.Catalog                  (NewVersion (..))

import           Servant.API
import           Servant.Server

serveLeader :: ServerT (NamedRoutes LeadApi) AppLeader
serveLeader = LeadApi
  { lOrder = mount (Proxy @(NamedRoutes LeadOrderApi)) LOrderEnv serveLOrder
  , listUnits = map L.unitChoice <$> db U.listUnits
  , listParts = L.parts <$> db C.partDirectory
  , addPart = \input -> do
      details <- validated (L.partDetails input)
      SavedEntry . Part.sku <$> db (Part.createComponent details)
  , editPart = \sku input -> done $
      change C.partDirectory (L.editPart sku input) (uncurry Part.updateComponent)
  , listModels = L.models <$> db C.modelDirectory
  , addModel = saveModel M.createModel
  , getModel = \code -> L.modelCard <$> db (C.modelCard code)
  , editModel = \code input -> done $ saveModel (C.editModel code) input
  , addVersion = \code (NewVersion n) -> do
      version <- validated (L.positive n)
      L.created . B.id <$> db (C.addVersion code version)
  , getVersion = \code n -> L.supplyNorms <$> db (C.supplyNorms code n)
  , changeItems = \code n input -> done $ change (C.draft code n) (L.composition input) C.replaceItems
  , releaseVersion = \code n -> done $ change (C.versionItems code n) L.release B.releaseBomVersion
  , listAssemblers = L.assemblers <$> db Staff.profiles
  , listJobs = map L.jobSummary <$> db D.batches
  , getJob = \n -> L.jobCard <$> zone <*> db (D.batch $ Id n)
  , pauseJob = \n -> update n L.pauseJob
  , resumeJob = \n -> update n L.resumeJob
  , completeJob = \n -> do
      now <- liftIO getCurrentTime
      done $ change (D.batch $ Id n) L.completeJob (flip J.completeJob now)
  , listReworks = L.reworks <$> db D.batches
  , assignRework = \n input -> L.created . R.id <$>
      change (D.repairData $ Id n) (L.assignRepair input) R.createRework
  }
  where
    saveModel save input = do
      details <- validated (L.modelDetails input)
      SavedEntry . M.code <$> db (save details)
    update n rule = done $ change (D.batch $ Id n) rule (J.setJobStatus $ Id n)
