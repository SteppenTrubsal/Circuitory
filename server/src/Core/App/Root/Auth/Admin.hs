{-# LANGUAGE DataKinds #-}
module Core.App.Root.Auth.Admin where

import           Core.App.Core
import           Core.App.Root.Auth
import           Core.Auth.Grant
import           Core.Auth.Type

import           Monad

data AdminEnv = AdminEnv
  { auth    :: AuthEnv
  , granted :: Grant 'Admin
  }

instance HasApp AdminEnv where
  appEnv = appEnv . auth

type AppAdmin = App AdminEnv
