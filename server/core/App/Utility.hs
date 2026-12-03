module App.Utility where

import           Config

import           Control.Lens

import           Network.Wai.Handler.Warp

setApp :: HasConfig m => m Settings
setApp = do
  conf <- getConfig
  pure $ setPort (conf ^. common . port) defaultSettings
