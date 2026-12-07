{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
module Core.Api.Root.Auth.Leader.Order where

import           GHC.Generics

data LeadOrderApi mode
  = LeadOrderApi
  deriving stock (Generic)
