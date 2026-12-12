{-# LANGUAGE TypeApplications #-}
module Core.Serve.Root where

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

import           Data.Proxy

import           Servant.API
import           Servant.Server


serveRoot :: ServerT Api AppRoot
serveRoot = RootApi
  { auth  = auth'
  , login = login'
  }


login' :: Credentials -> AppRoot (SetCookieHead Me)
login' creds = do
  (cookie, u) <- signIn creds
  pure $ addHeader cookie (toMe u)

auth' :: CookieJar -> ServerT (NamedRoutes AuthApi) AppRoot
auth' jar =
  enter (Proxy @(NamedRoutes AuthApi)) (authentificate jar) serveAuth
