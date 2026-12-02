{-# LANGUAGE DerivingStrategies         #-}
{-# LANGUAGE GeneralizedNewtypeDeriving #-}
{-# LANGUAGE FlexibleInstances          #-}
module Core.App where

import           Control.Monad.Reader

import           Core.Class
import           Core.Env

import           Http

newtype App a
  = App { unApp :: ReaderT AppEnv IO a }
  deriving newtype (Applicative, Functor, Monad, MonadIO, MonadReader AppEnv)

instance HasConfig App where
  getConfig = asks config

instance HasApplication App where
  getApplication = buildApplication <$> getConfig

runAppIO :: AppEnv -> App a -> IO a
runAppIO env act =
  runReaderT (unApp act) env
