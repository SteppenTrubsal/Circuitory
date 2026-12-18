{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE TypeOperators      #-}
{-# LANGUAGE DataKinds          #-}
{-# LANGUAGE DeriveGeneric      #-}
{- HLINT ignore "Use newtype instead of data" -}
module Core.Api.Root.Auth.Assembler where

import           Core.Api.Root.Auth.Assembler.Assignment (AssignmentApi)

import           GHC.Generics

import           Servant.API

data AssemblerApi mode = AssemblerApi
  { assignment :: mode :- "assignment" :> NamedRoutes AssignmentApi
  }
  deriving stock (Generic)
