{-# LANGUAGE TypeApplications #-}
module Core.Serve.Root where

import           Control.Monad.IO.Class

import           Core.Api
import           Core.Api.Headers
import           Core.Api.Root
import           Core.Api.Root.Auth
import           Core.App.Root
import           Core.Auth
import           Core.Auth.Type
import           Core.Combinator
import           Core.Serve.Root.Auth
import           Core.Union

import           Data.ByteString            (ByteString)
import qualified Data.ByteString            as BS
import           Data.Proxy

import           Servant.API
import           Servant.Server
import           Servant.Server.StaticFiles


serveRoot :: ServerT Api AppRoot
serveRoot = RootApi
  { auth   = authHandler
  , login  = loginHandler
  , assets = assetsHandler
  , hello  = helloHandler
  }


loginHandler :: Credentials -> AppRoot (SetCookieHead Me)
loginHandler creds = do
  (cookie, u) <- signIn creds
  pure $ addHeader cookie (toMe u)

authHandler :: CookieJar -> ServerT (NamedRoutes AuthApi) AppRoot
authHandler jar =
  enter (Proxy @(NamedRoutes AuthApi)) (authentificate jar) serveAuth

assetsHandler :: ServerT Raw m
assetsHandler = serveDirectoryWebApp "public/assets"

helloHandler :: AppRoot ByteString
helloHandler = liftIO (BS.readFile "public/index.html")
