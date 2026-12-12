{-# LANGUAGE OverloadedStrings #-}
module Core.Auth.Cookie where

import           Config.Cookies

import           Control.Lens

import           Core.Auth.Type
import           Core.Combinator

import           Data.ByteArray.Encoding
import           Data.ByteString         (ByteString)
import qualified Data.ByteString         as BS
import qualified Data.Text.Encoding      as TE
import           Data.Time

import           Web.Cookie


cookieName :: ByteString
cookieName = "sid"

getSessionId :: CookieJar -> Either CookieErr SessionId
getSessionId jar = do
  CookieVal token <- getCookie cookieName jar
  case convertFromBase Base64URLUnpadded (TE.encodeUtf8 token) of
    Right bytes
      | BS.length bytes == 32 -> Right (SessionId token)
    _                         -> Left $ ParseError "Invalid sid"

issueSessionCookie :: CookieConf -> SessionId -> UTCTime -> SetCookie
issueSessionCookie cfg sid dl = (baseCookie cfg)
  { setCookieValue   = TE.encodeUtf8 (unSid sid)
  , setCookieExpires = Just dl
  }

clearSessionCookie :: CookieConf -> SetCookie
clearSessionCookie cfg = (baseCookie cfg)
  { setCookieValue   = ""
  , setCookieMaxAge  = Just 0
  , setCookieExpires = Just (UTCTime (fromGregorian 1970 1 1) 0)
  }

baseCookie :: CookieConf -> SetCookie
baseCookie cfg = defaultSetCookie
  { setCookieName     = cookieName
  , setCookiePath     = Just "/"
  , setCookieHttpOnly = cfg ^. httpOnly
  , setCookieSecure   = cfg ^. secureOnly
  , setCookieSameSite = Just sameSiteStrict
  }
