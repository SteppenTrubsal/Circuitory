{-# LANGUAGE DataKinds        #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE RankNTypes       #-}
module Http (HasHttp (..), buildApplication) where

import           Api

import           Class

import           Config

import           Data.Proxy

import           Network.Wai.Handler.Warp

import           Servant.Server

import           Server

buildApplication :: Applicative m => (forall a. m a -> IO a) -> Application
buildApplication run = serve (Proxy @Api) (server run)

warpSettings :: Config -> Settings
warpSettings cfg =
  Warp.setPort (cfg ^. common . port) Warp.defaultSettings

runHttp :: Config -> Application -> IO ()
runHttp cfg = Warp.runSettings (warpSettings cfg)
