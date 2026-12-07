module Core.App.Root where

import           Core.App.Core

import           Monad

data RootEnv
  = RootEnv

type AppRoot = App RootEnv

mkRequestEnv :: AppEnv -> RootEnv
mkRequestEnv _ = RootEnv
