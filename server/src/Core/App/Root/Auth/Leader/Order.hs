module Core.App.Root.Auth.Leader.Order where

import           Core.App.Core
import           Core.App.Root.Auth.Leader

import           Monad

data LOrderEnv = LOrderEnv
  { leader :: LeaderEnv
  }

instance HasApp LOrderEnv where
  appEnv = appEnv . leader

type AppLOrder = App LOrderEnv
