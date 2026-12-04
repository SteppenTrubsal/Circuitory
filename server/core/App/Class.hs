module App.Class (HasApp (..)) where

import           Config

import           Env.Core (AppEnv)


class HasConfig env => HasApp env where
  getApp :: env -> AppEnv

instance HasApp AppEnv where
  getApp = id
