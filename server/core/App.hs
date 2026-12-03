module App where
import           App.Class
import           App.Core
import           App.Utility

import           Config

import           Control.Monad.IO.Class

import           Env

import           Http

import           Network.Wai.Handler.Warp

runApp :: Config -> IO ()
runApp cfg = runAppIO env runCore
  where
    env = mkEnv (AppDeps cfg)

runCore :: (HasApp m, MonadIO m) => m ()
runCore = do
  application <- getApplication
  setts       <- setApp
  liftIO $ runSettings setts application
