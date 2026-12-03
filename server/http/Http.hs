{-# LANGUAGE DataKinds #-}
{-# LANGUAGE TypeOperators #-}
module Http (HasHttp (..), buildApplication) where

import           Config         (Config)

import           Data.Proxy     (Proxy (..))

import           Network.Wai    (Application)

import           Servant.API    (GetNoContent, NoContent (..), (:>))
import           Servant.Server (serve)


class Monad m => HasHttp m where
  getApplication :: m Application


type HealthAPI = "health" :> GetNoContent

buildApplication :: Config -> Application
buildApplication _ = serve (Proxy :: Proxy HealthAPI) (pure NoContent)
