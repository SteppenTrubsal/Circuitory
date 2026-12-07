{-# LANGUAGE TypeApplications #-}
module Core.Serve where

import           Control.Exception    (try)
import           Control.Monad.Except

import           Core.Api
import           Core.App.Core
import           Core.App.Root
import           Core.Serve.Root

import           Data.Proxy

import           Monad

import           Servant.Server

runRequest :: AppEnv -> AppRoot a -> Handler a
runRequest env act = Handler $ ExceptT $ try @ServerError $ runAppIO (mkRequestEnv env) act

serveCore :: AppEnv -> Server Api
serveCore env = hoistServer (Proxy @Api) (runRequest env) serveRoot
