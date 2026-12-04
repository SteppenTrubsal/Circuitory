{-# LANGUAGE NamedFieldPuns #-}
module Baza.Env where

import           Baza.Class

import           Config

import           Core

data BasicEnv = BasicEnv
  { config :: Config
  }

mkBasic :: AppDeps -> BasicEnv
mkBasic (AppDeps {conf}) =
  BasicEnv conf

instance HasConfig BasicEnv where
  getConf = config
