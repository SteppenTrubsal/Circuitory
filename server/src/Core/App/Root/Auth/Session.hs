module Core.App.Root.Auth.Session where

import           Core.App.Root.Auth

import           Monad

data SessionEnv = SessionEnv
  { auth :: AuthEnv
  }

type AppSession = App SessionEnv
