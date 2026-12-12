{-# LANGUAGE DataKinds #-}
module Core.App.Root.Auth.Leader where

import           Core.App.Core
import           Core.App.Root.Auth
import           Core.Auth.Grant
import           Core.Auth.Type

import           Monad

data LeaderEnv = LeaderEnv
  { auth    :: AuthEnv
  , granted :: Grant 'ProdLead
  }

instance HasApp LeaderEnv where
  appEnv = appEnv . auth

type AppLeader = App LeaderEnv
