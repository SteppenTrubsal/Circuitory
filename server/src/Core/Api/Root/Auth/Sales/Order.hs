{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
module Core.Api.Root.Auth.Sales.Order where

import           GHC.Generics

data SalesOrderApi mode
  = SalesOrderApi
  deriving stock (Generic)
