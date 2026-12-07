module Core.App.Root.Auth where

import           Core.App.Root

import           Monad

data AuthEnv = AuthEnv
  { root :: RootEnv
  }

type AppAuth = App AuthEnv
