module Env.Core where

import           Config

data AppEnv = AppEnv
  { config :: Config
  }
