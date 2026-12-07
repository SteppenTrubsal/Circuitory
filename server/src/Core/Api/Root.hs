{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DataKinds          #-}
{-# LANGUAGE TypeOperators      #-}
{-# LANGUAGE DeriveGeneric      #-}
module Core.Api.Root where

import           Core.Api.Root.Auth

import           GHC.Generics

import           Servant.API

data RootApi mode = RootApi
  { auth :: mode :- "auth" :> NamedRoutes AuthApi
  }
  deriving stock (Generic)
