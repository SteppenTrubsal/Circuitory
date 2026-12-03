module Env.Deps where
import Config

newtype AppDeps = AppDeps
  { conf :: Config
  }