module Core.Serve.Root.Auth.Session where

import           Core.Api.Root.Auth.Session
import           Core.App.Root.Auth.Session

import           Servant.API
import           Servant.Server


serveSession :: ServerT (NamedRoutes SessionApi) AppSession
serveSession = SessionApi emptyServer
