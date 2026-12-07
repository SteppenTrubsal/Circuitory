module Core.App.Root.Auth.Leader where

import           Core.App.Root.Auth

import           Monad

data LeaderEnv = LeaderEnv
  { auth :: AuthEnv
  }

type AppLeader = App LeaderEnv
