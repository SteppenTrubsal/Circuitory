module Core.App.Root.Auth.Sales.Order where

import           Core.App.Root.Auth.Sales

import           Monad

data SOrderEnv = SOrderEnv
  { sales :: SalesEnv
  }

type AppSOrder = App SOrderEnv
