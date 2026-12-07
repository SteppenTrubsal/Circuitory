{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE TypeOperators      #-}
module Core.Api.Root.Auth.Order where

import           GHC.Generics

import           Servant.API

data OrderApi mode = OrderApi
  { pending :: mode :- EmptyAPI
  }
  deriving stock (Generic)
