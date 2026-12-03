{-# LANGUAGE DerivingStrategies         #-}
{-# LANGUAGE GeneralizedNewtypeDeriving #-}
{-# LANGUAGE FlexibleInstances          #-}
module App.Core where

import           Config

import           Control.Monad.Reader

import           Env

import           Http

newtype App env a
  = App { unApp :: ReaderT env IO a }
  deriving newtype (Applicative, Functor, Monad, MonadIO, MonadReader env)

instance HasConfig (App AppEnv) where
  getConfig = asks config

instance HasHttp (App AppEnv) where
  getApplication = do
    env <- getConfig
    pure $ buildApplication $ runAppIO env

runAppIO :: env -> App env a -> IO a
runAppIO env action = runReaderT (unApp action) env
