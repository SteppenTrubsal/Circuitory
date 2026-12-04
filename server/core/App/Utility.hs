module App.Utility where

import           Config

import           Control.Lens
import           Control.Monad.Reader     (MonadReader, asks)

import           Network.Wai.Handler.Warp

setApp :: (MonadReader env m, HasConfig env) => m Settings
setApp = do
  conf <- asks getConfig
  pure $ setPort (conf ^. common . port) defaultSettings
