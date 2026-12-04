{-# LANGUAGE DataKinds        #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE RankNTypes       #-}
module Http (HasHttp (..), buildApplication, runHttp) where

import           Api

import           Class

import           Config

import           Control.Lens             ((^.))

import           Data.Proxy

import qualified Network.Wai.Handler.Warp as Warp

import           Servant.Server

import           Server

buildApplication :: Applicative m => (forall a. m a -> IO a) -> Application
buildApplication run = serve (Proxy @Api) (server run)

warpSettings :: Config -> Warp.Settings
warpSettings cfg =
  Warp.setPort (cfg ^. common . port) Warp.defaultSettings

runHttp :: Config -> Application -> IO ()
runHttp cfg = Warp.runSettings (warpSettings cfg)
