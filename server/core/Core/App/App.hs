{-# LANGUAGE DerivingStrategies         #-}
{-# LANGUAGE GeneralizedNewtypeDeriving #-}
module Core.App.App where

import           Control.Monad.Reader

newtype App env act
  = App { unApp :: ReaderT env IO act }
  deriving newtype (Applicative, Functor, Monad, MonadIO, MonadReader env)
