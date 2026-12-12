{-# LANGUAGE DataKinds #-}
module Core.Api.Headers where

import           Servant

import           Web.Cookie

type SetCookieHead a = Headers '[Header "Set-Cookie" SetCookie] a
