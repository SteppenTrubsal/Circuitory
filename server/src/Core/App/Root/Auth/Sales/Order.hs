module Core.App.Root.Auth.Sales.Order where

import           Core.App.Core
import           Core.App.Root.Auth.Sales

import           Monad

data SOrderEnv = SOrderEnv
  { sales :: SalesEnv
  }

instance HasApp SOrderEnv where
  appEnv = appEnv . sales

type AppSOrder = App SOrderEnv
