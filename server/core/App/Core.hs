{-# LANGUAGE DerivingStrategies         #-}
{-# LANGUAGE GeneralizedNewtypeDeriving #-}
module App.Core (App, runAppIO) where

import           Control.Monad.Reader

newtype App env a
  = App { unApp :: ReaderT env IO a }
  deriving newtype (Applicative, Functor, Monad, MonadIO, MonadReader env)

runAppIO :: env -> App env a -> IO a
runAppIO env action = runReaderT (unApp action) env
