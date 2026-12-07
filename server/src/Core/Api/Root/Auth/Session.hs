{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
module Core.Api.Root.Auth.Session where

import           GHC.Generics

data SessionApi mode
  = SessionApi
  deriving stock (Generic)
