{-# LANGUAGE DataKinds        #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE RankNTypes       #-}
module Http (HasHttp (..), buildApplication) where

import           Api

import           Class

import           Data.Proxy

import           Servant.Server

import           Server

buildApplication :: Applicative m => (forall a. m a -> IO a) -> Application
buildApplication run = serve (Proxy @Api) (server run)
