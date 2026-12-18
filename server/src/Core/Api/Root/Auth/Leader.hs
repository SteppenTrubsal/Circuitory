{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE TypeOperators #-}
module Core.Api.Root.Auth.Leader where

import           Core.Api.Root.Auth.Leader.Order

import           Data.Int                        (Int64)
import           Data.Text                       (Text)

import           GHC.Generics                    (Generic)

import           Protocol
import           Protocol.Catalog
import           Protocol.Production

import           Servant.API

data LeadApi mode = LeadApi
  { lOrder         :: mode :- "order" :> NamedRoutes LeadOrderApi
  , listUnits      :: mode :- "unit" :> Get '[JSON] [UnitChoice]
  , listParts      :: mode :- "component" :> Get '[JSON] [Part]
  , addPart        :: mode :- "component" :> ReqBody '[JSON] PartInput :> PostCreated '[JSON] SavedEntry
  , editPart       :: mode :- "component" :> Capture "sku" Text :> ReqBody '[JSON] PartInput :> PutNoContent
  , listModels     :: mode :- "model" :> Get '[JSON] [DeviceSummary]
  , addModel       :: mode :- "model" :> ReqBody '[JSON] ModelInput :> PostCreated '[JSON] SavedEntry
  , getModel       :: mode :- "model" :> Capture "code" Text :> Get '[JSON] DeviceDetail
  , editModel      :: mode :- "model" :> Capture "code" Text :> ReqBody '[JSON] ModelInput :> PutNoContent
  , addVersion     :: mode :- "model" :> Capture "code" Text :> "bom" :> ReqBody '[JSON] NewVersion :> PostCreated '[JSON] Created
  , getVersion     :: mode :- "model" :> Capture "code" Text :> "bom" :> Capture "version" Int :> Get '[JSON] [SupplyNorm]
  , changeItems    :: mode :- "model" :> Capture "code" Text :> "bom" :> Capture "version" Int :> "items" :> ReqBody '[JSON] Composition :> PutNoContent
  , releaseVersion :: mode :- "model" :> Capture "code" Text :> "bom" :> Capture "version" Int :> "release" :> PostNoContent
  , listAssemblers :: mode :- "assembler" :> Get '[JSON] [AssemblerChoice]
  , listJobs       :: mode :- "job" :> Get '[JSON] [JobSummary]
  , getJob         :: mode :- "job" :> Capture "number" Int64 :> Get '[JSON] Job
  , pauseJob       :: mode :- "job" :> Capture "number" Int64 :> "pause" :> PostNoContent
  , resumeJob      :: mode :- "job" :> Capture "number" Int64 :> "resume" :> PostNoContent
  , completeJob    :: mode :- "job" :> Capture "number" Int64 :> "complete" :> PostNoContent
  , listReworks    :: mode :- "rework" :> Get '[JSON] [ReworkSummary]
  , assignRework   :: mode :- "check" :> Capture "number" Int64 :> "rework" :> ReqBody '[JSON] Repair :> PostCreated '[JSON] Created
  }
  deriving (Generic)
