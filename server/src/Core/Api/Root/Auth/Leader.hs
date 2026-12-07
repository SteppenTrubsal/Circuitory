{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE TypeOperators      #-}
{-# LANGUAGE DataKinds          #-}
{-# LANGUAGE DeriveGeneric      #-}
module Core.Api.Root.Auth.Leader where

import           Core.Api.Root.Auth.Leader.Order

import           GHC.Generics

import           Servant.API

data LeadApi mode = LeadApi
  { lOrder :: mode :- "order" :> NamedRoutes LeadOrderApi
  }
  deriving stock (Generic)
