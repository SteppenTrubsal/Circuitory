{-# LANGUAGE TypeApplications #-}
module Env.Core where

import           App.Core (runAppIO)

import           Config

import           Env.Deps (AppDeps)

import           Http     (HasHttp (..), buildApplication)

newtype AppEnv
  = AppEnv { appDeps :: AppDeps }

instance HasConfig AppEnv where
  getConfig = getConfig . appDeps

instance HasHttp AppEnv where
  getApplication env = buildApplication (runAppIO @AppEnv env)
