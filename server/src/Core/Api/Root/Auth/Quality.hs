{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE TypeOperators #-}
module Core.Api.Root.Auth.Quality where

import           Data.Int            (Int64)
import           Data.Text           (Text)

import           GHC.Generics        (Generic)

import           Protocol
import           Protocol.Production

import           Servant.API

data QualityApi mode = QualityApi
  { queue   :: mode :- "queue" :> Get '[JSON] [QueuedCheck]
  , target  :: mode :- "queue" :> Capture "kind" Text :> Capture "number" Int64 :> Get '[JSON] CheckTarget
  , check   :: mode :- "queue" :> Capture "kind" Text :> Capture "number" Int64 :> "check" :> ReqBody '[JSON] Check :> PostCreated '[JSON] Created
  , history :: mode :- "check" :> Get '[JSON] [CheckHistoryEntry]
  , report  :: mode :- "check" :> Capture "number" Int64 :> Get '[JSON] CheckReport
  }
  deriving (Generic)
