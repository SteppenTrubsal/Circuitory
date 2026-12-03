{-# LANGUAGE DataKinds          #-}
{-# LANGUAGE TypeOperators      #-}
{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
module Api where

import           GHC.Generics

import           Servant.API

type Api = NamedRoutes RootApi

data RootApi mode = RootApi
  { health :: mode :- "health" :> GetNoContent
  }
  deriving stock (Generic)
