{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
module Core.Api.Root.Auth.Order where

import           GHC.Generics

data OrderApi mode
  = OrderApi
  deriving stock (Generic)
