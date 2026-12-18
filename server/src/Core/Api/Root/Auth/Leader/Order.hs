{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE TypeOperators #-}
module Core.Api.Root.Auth.Leader.Order where

import           Data.Int            (Int64)

import           GHC.Generics        (Generic)

import           Protocol
import           Protocol.Production

import           Servant.API

data LeadOrderApi mode = LeadOrderApi
  { planning    :: mode :- Get '[JSON] [Planning]
  , positions   :: mode :- Capture "number" Int64 :> Get '[JSON] [PlanningPosition]
  , planJob     :: mode :- Capture "number" Int64 :> "jobs" :> ReqBody '[JSON] Plan :> PostCreated '[JSON] Created
  , resumeOrder :: mode :- Capture "number" Int64 :> "resume" :> PostNoContent
  }
  deriving (Generic)
