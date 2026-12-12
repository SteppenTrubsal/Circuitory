module Core.App.Root.Auth.Order where

import           Core.App.Core
import           Core.App.Root.Auth

import           Monad

data OrderEnv = OrderEnv
  { auth :: AuthEnv
  }

instance HasApp OrderEnv where
  appEnv = appEnv . auth

type AppOrder = App OrderEnv
