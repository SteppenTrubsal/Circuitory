{-# LANGUAGE TypeOperators         #-}
{-# LANGUAGE FlexibleInstances     #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE TypeFamilies          #-}
{-# LANGUAGE TypeApplications      #-}
{-# LANGUAGE ScopedTypeVariables   #-}
module Core.Combinator
  ( Cookies
  , getCookie
  , CookieErr(..)
  , CookieJar
  , CookieVal(..)
  ) where

import           Core.Combinator.Actions
import           Core.Combinator.Error
import           Core.Combinator.Jar
import           Core.Combinator.Value

import           Data.Proxy

import           Network.HTTP.Types.Header
import           Network.Wai

import           Servant.API
import           Servant.Server
import           Servant.Server.Internal.Delayed
import           Servant.Server.Internal.DelayedIO

import           Web.Cookie                        (parseCookies)

data Cookies

instance HasServer api ctx => HasServer (Cookies :> api) ctx where
  type ServerT (Cookies :> api) m = CookieJar -> ServerT api m

  hoistServerWithContext _ ctx nt server =
    hoistServerWithContext (Proxy @api) ctx nt . server

  route _ ctx server = route (Proxy @api) ctx $
    addParameterCheck server $ withRequest $ \req ->
      pure $ concat
        [ parseCookies raw
        | (name, raw) <- requestHeaders req
        , name == hCookie
        ]
