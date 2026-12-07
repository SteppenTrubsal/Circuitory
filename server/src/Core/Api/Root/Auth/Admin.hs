{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
module Core.Api.Root.Auth.Admin where

import           GHC.Generics

data AdminApi mode
  = AdminApi
  deriving stock (Generic)
