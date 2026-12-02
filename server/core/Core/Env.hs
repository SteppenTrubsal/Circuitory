module Core.Env where

import           Config

import           Core.Deps

data AppEnv = AppEnv
  { config :: Config
  }

mkEnv :: AppDeps -> AppEnv
mkEnv deps = AppEnv
  { config = depConf deps
  }
