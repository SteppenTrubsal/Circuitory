{-# LANGUAGE TypeApplications #-}
module Core.App where

import           Config
import           Config.Common

import           Control.Lens
import           Control.Monad.Reader

import           Core.Api
import           Core.App.Core
import           Core.Serve

import           Network.Wai.Handler.Warp

import           Servant

runServer :: AppCore ()
runServer = do
  env <- ask
  liftIO $ runSettings (mkSettings $ env ^. conf) $ serve (Proxy @Api) (serveCore env)


mkSettings :: Config -> Settings
mkSettings cfg =
  setPort (cfg ^. common . port) defaultSettings
