module App where

import           App.Core
import           App.Utility

import           Config

import           Control.Monad.IO.Class
import           Control.Monad.Reader     (asks)

import           Env

import           Http

import           Network.Wai.Handler.Warp

runApp :: Config -> IO ()
runApp cfg = runAppIO env runCore
  where
    env = mkEnv (AppDeps cfg)

runCore :: HasApp env => App env ()
runCore = do
  application <- asks (getApplication . getApp)
  setts       <- setApp
  liftIO $ runSettings setts application
