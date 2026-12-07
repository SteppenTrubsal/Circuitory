module Core.Serve.Root.Auth.Admin where

import           Core.Api.Root.Auth.Admin
import           Core.App.Root.Auth.Admin

import           Servant.API
import           Servant.Server


serveAdmin :: ServerT (NamedRoutes AdminApi) AppAdmin
serveAdmin = AdminApi emptyServer
