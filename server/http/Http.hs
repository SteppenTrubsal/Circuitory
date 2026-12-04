{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE RankNTypes       #-}
module Http (HasHttp (..), buildApplication) where

import           Api

import           Class

import           Control.Monad.IO.Class (liftIO)
import           Data.Proxy

import           Servant.Server

import           Server

buildApplication :: Applicative m => (forall a. m a -> IO a) -> Application
buildApplication run = serve api (hoistServer api (liftIO . run) rootServer)
  where
    api = Proxy @Api
