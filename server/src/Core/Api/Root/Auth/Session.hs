{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE TypeOperators      #-}
module Core.Api.Root.Auth.Session where

import           GHC.Generics

import           Servant.API

data SessionApi mode = SessionApi
  { pending :: mode :- EmptyAPI
  }
  deriving stock (Generic)
