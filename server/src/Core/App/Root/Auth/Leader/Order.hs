module Core.App.Root.Auth.Leader.Order where

import           Core.App.Root.Auth.Leader

import           Monad

data LOrderEnv = LOrderEnv
  { leader :: LeaderEnv
  }

type AppLOrder = App LOrderEnv
