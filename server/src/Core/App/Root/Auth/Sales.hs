module Core.App.Root.Auth.Sales where

import           Core.App.Root.Auth

import           Monad

data SalesEnv = SalesEnv
  { auth :: AuthEnv
  }

type AppSales = App SalesEnv
