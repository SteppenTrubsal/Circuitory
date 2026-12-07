module Core.Api where

import           Core.Api.Root

import           Servant.API

type Api = NamedRoutes RootApi
