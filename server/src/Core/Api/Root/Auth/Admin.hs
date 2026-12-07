{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE TypeOperators      #-}
module Core.Api.Root.Auth.Admin where

import           GHC.Generics

import           Servant.API

data AdminApi mode = AdminApi
  { pending :: mode :- EmptyAPI
  }
  deriving stock (Generic)
