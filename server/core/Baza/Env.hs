{-# LANGUAGE FlexibleInstances #-}
{-# LANGUAGE NamedFieldPuns    #-}
module Baza.Env where

import           Baza.Class

import           Config

import           Control.Monad.Reader (asks)

import           Core

import           Http                 (HasHttp (..), buildApplication)

import           Nested.Nikto.Monad   (NiktoApp, runNikto)

data BasicEnv = BasicEnv
  { config :: Config
  }

mkBasic :: AppDeps -> BasicEnv
mkBasic (AppDeps {conf}) =
  BasicEnv conf

instance HasConfig BasicEnv where
  getConf = config

instance HasHttp (App BasicEnv) where
  getApplication = asks $ \basic -> buildApplication (runGuest basic)

runGuest :: BasicEnv -> NiktoApp a -> IO a
runGuest basic = runAppIO basic . runNikto
