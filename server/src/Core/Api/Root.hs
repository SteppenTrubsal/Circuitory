{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DataKinds          #-}
{-# LANGUAGE TypeOperators      #-}
{-# LANGUAGE DeriveGeneric      #-}
module Core.Api.Root where

import           Core.Api.Root.Auth
import           Core.Combinator

import           GHC.Generics

import           Servant.API

data RootApi mode = RootApi
  { auth :: mode :- "auth" :> Cookies :> NamedRoutes AuthApi
  }
  deriving stock (Generic)
