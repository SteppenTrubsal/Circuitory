{-# LANGUAGE DataKinds        #-}
{-# LANGUAGE FlexibleContexts #-}
module Core.Union where

import           Data.Proxy

import           Monad

import           Servant.Server

mount
  :: HasServer api '[]
  => Proxy api
  -> (parent -> child)
  -> ServerT api (App child)
  -> ServerT api (App parent)
mount api make = hoistServer api (withEnv make)
