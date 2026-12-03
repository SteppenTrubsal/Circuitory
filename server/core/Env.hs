module Env(AppDeps(..), AppEnv(..), mkEnv) where
import           Env.Core
import           Env.Deps

mkEnv :: AppDeps -> AppEnv
mkEnv deps
  = AppEnv (conf deps)
