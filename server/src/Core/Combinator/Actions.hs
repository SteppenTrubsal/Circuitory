{-# LANGUAGE OverloadedStrings #-}
module Core.Combinator.Actions where

import           Core.Combinator.Error
import           Core.Combinator.Jar
import           Core.Combinator.Value

import           Data.ByteString       (ByteString)

import           Servant.API


getCookie
  :: FromHttpApiData a
  => ByteString
  -> CookieJar
  -> Either CookieErr (CookieVal a)
getCookie name jar =
  case [val | (key, val) <- jar, key == name] of
    []    -> Left MissingCookie
    [raw] -> case parseHeader raw of
      Left err  -> Left $ ParseError err
      Right val -> Right (CookieVal val)
    _     -> Left $ ParseError "Dublicate"
