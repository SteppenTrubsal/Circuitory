{-# LANGUAGE DerivingStrategies         #-}
{-# LANGUAGE GeneralizedNewtypeDeriving #-}
module Monad where

import           Control.Exception
import           Control.Monad.Reader

newtype App env a
  = App { unApp :: ReaderT env IO a }
  deriving newtype (Applicative, Functor, Monad, MonadIO, MonadReader env)

runAppIO :: env -> App env a -> IO a
runAppIO env (App act) = runReaderT act env

withEnv :: (parent -> child) -> App child a -> App parent a
withEnv make (App act) = App (withReaderT make act)

abort :: Exception e => e -> App env a
abort = liftIO . throwIO

descend :: App parent child -> App child a -> App parent a
descend make act = do
  child <- make
  withEnv (const child) act
