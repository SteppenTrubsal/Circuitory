module Core.App.Root.Auth where

import           Core.App.Core
import           Core.App.Root
import           Core.Auth.Type

import           Monad

data AuthEnv = AuthEnv
  { root :: RootEnv
  , user :: User
  , sid  :: SessionId
  }

type AppAuth = App AuthEnv

instance HasApp AuthEnv where
  appEnv = appEnv . root

