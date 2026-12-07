module Core.App.Root.Auth.Order where

import           Core.App.Root.Auth

import           Monad

data OrderEnv = OrderEnv
  { auth :: AuthEnv
  }

type AppOrder = App OrderEnv
