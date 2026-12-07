{-# LANGUAGE TemplateHaskell #-}
module Core.App.Core where

import           Config

import           Control.Lens

import           Core.Deps

import           Monad

data AppEnv = AppEnv
  { _conf :: Config
  }
makeLenses ''AppEnv

type AppCore = App AppEnv

mkEnv :: AppDeps -> AppEnv
mkEnv deps = AppEnv
  { _conf = config deps
  }
