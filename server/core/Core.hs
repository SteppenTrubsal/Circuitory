module Core(runApp) where

import           Config

import           Control.Lens
import           Control.Monad.IO.Class

import           Core.App
import           Core.Class
import           Core.Deps
import           Core.Env

import           Network.Wai.Handler.Warp

runApp :: Config -> IO ()
runApp conf = runAppIO env serveApp
  where
    env = mkEnv $ AppDeps conf

serveApp :: (HasApp m, MonadIO m) => m ()
serveApp = do
  sts <- setApp
  app <- getApplication
  liftIO $ runSettings sts app

setApp :: HasConfig m => m Settings
setApp = do
  conf <- getConfig
  pure $ setPort (conf ^. common . port) defaultSettings
