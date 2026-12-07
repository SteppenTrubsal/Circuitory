{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE TypeOperators      #-}
module Core.Api.Root.Auth.Leader.Order where

import           GHC.Generics

import           Servant.API

data LeadOrderApi mode = LeadOrderApi
  { pending :: mode :- EmptyAPI
  }
  deriving stock (Generic)
