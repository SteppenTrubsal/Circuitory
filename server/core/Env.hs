module Env (AppDeps (..), AppEnv, HasApp (..), mkEnv) where

import           App.Class (HasApp (..))
import           Env.Core  (AppEnv (..))
import           Env.Deps  (AppDeps (..))

mkEnv :: AppDeps -> AppEnv
mkEnv = AppEnv
