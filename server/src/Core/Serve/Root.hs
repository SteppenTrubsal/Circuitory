{-# LANGUAGE TypeApplications #-}
module Core.Serve.Root where

import           Core.Api
import           Core.Api.Root
import           Core.Api.Root.Auth
import           Core.App.Root
import           Core.App.Root.Auth
import           Core.Serve.Root.Auth
import           Core.Union

import           Data.Proxy

import           Servant.API
import           Servant.Server


serveRoot :: ServerT Api AppRoot
serveRoot = RootApi
  { auth = mount (Proxy @(NamedRoutes AuthApi)) AuthEnv serveAuth
  }
