{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE TypeOperators #-}
module Core.Api.Root.Auth.Assembler.Assignment where

import           Data.Int            (Int64)
import           Data.Text           (Text)

import           GHC.Generics        (Generic)

import           Protocol.Production

import           Servant.API

data AssignmentApi mode = AssignmentApi
  { listAssignments :: mode :- Get '[JSON] [AssignmentSummary]
  , getAssignment   :: mode :- Capture "kind" Text :> Capture "number" Int64 :> Get '[JSON] Assignment
  , startWork       :: mode :- Capture "kind" Text :> Capture "number" Int64 :> "start" :> PostNoContent
  , finishJob       :: mode :- "job" :> Capture "number" Int64 :> "finish" :> ReqBody '[JSON] Output :> PostNoContent
  , finishRework    :: mode :- "rework" :> Capture "number" Int64 :> "finish" :> PostNoContent
  }
  deriving (Generic)
