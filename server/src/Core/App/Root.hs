module Core.App.Root where

import           Core.App.Core

import           Monad

data RootEnv = RootEnv
  { core :: AppEnv
  }

type AppRoot = App RootEnv

mkRequestEnv :: AppEnv -> RootEnv
mkRequestEnv = RootEnv

instance HasApp RootEnv where
  appEnv = core
