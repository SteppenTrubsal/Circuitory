module Server (rootServer) where

import           Api
import           Handler
import           Servant.Server (ServerT)

rootServer :: Applicative m => ServerT Api m
rootServer =
  RootApi
    { health = healthHandler
    }
