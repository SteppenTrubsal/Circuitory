{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE TypeOperators      #-}
module Core.Api.Root.Auth.Assembler.Assignment where

import           GHC.Generics

import           Servant.API

data AssignmentApi mode = AssignmentApi
  { pending :: mode :- EmptyAPI
  }
  deriving stock (Generic)
