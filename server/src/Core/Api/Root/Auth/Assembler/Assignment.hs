{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
module Core.Api.Root.Auth.Assembler.Assignment where

import           GHC.Generics

data AssignmentApi mode
  = AssignmentApi
  deriving stock (Generic)
