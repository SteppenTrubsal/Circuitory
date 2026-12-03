module Handler where

import           Servant.API

healthHandler :: Applicative m => m NoContent
healthHandler = pure NoContent
