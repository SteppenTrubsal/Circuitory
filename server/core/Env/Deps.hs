module Env.Deps where
import           Config

newtype AppDeps
  = AppDeps { conf :: Config }

instance HasConfig AppDeps where
  getConfig = conf
