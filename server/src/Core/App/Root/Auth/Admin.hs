module Core.App.Root.Auth.Admin where

import           Core.App.Root.Auth

import           Monad

data AdminEnv = AdminEnv
  { auth :: AuthEnv
  }

type AppAdmin = App AdminEnv
