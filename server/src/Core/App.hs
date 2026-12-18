{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE OverloadedStrings #-}
module Core.App where

import           Config
import           Config.Common

import           Control.Lens
import           Control.Monad.Reader

import           Core.Api
import           Core.App.Core
import           Core.Serve

import qualified Network.Wai as Wai
import           Network.Wai.Handler.Warp

import           Servant (Proxy(..), serve)

runServer :: AppCore ()
runServer = do
  env <- ask
  liftIO $ runSettings (mkSettings $ env ^. conf) $ application env

-- При прямом открытии карточки Miso сам разбирает исходный адрес.
application :: AppEnv -> Wai.Application
application env = clientRoutes $ serve (Proxy @Api) (serveCore env)

clientRoutes :: Wai.Middleware
clientRoutes app req respond
  | Wai.requestMethod req == "GET" && page (Wai.pathInfo req) =
      app req { Wai.pathInfo = ["hello"] } respond
  | otherwise = app req respond
  where
    page [] = True
    page (section:_) = section `elem`
      ["login", "orders", "purchases", "production", "assignments", "quality",
       "warehouse", "clients", "suppliers", "models", "components", "employees"]


mkSettings :: Config -> Settings
mkSettings cfg =
  setPort (cfg ^. common . port) defaultSettings
