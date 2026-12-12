module Core.App.Root.Auth.Session where

import           Core.App.Core
import           Core.App.Root.Auth

import           Monad

data SessionEnv = SessionEnv
  { auth :: AuthEnv
  }

instance HasApp SessionEnv where
  appEnv = appEnv . auth

type AppSession = App SessionEnv
