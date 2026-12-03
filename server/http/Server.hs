{-# LANGUAGE RankNTypes #-}
module Server where
import           Api

import           Control.Monad.IO.Class

import           Data.Data

import           Handler

import           Servant.Server

server :: Applicative m => (forall a. m a -> IO a) -> Server Api
server run =
  hoistServer
    (Proxy :: Proxy Api)
    (liftIO . run)
    rootServer

rootServer :: Applicative m => ServerT Api m
rootServer =
  RootApi
    { health = healthHandler
    }
