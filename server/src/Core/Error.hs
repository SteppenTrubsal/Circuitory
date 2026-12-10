{-# LANGUAGE OverloadedStrings #-}
module Core.Error where

import           Data.Text               (Text)
import qualified Data.Text.Encoding      as TE
import qualified Data.Text.Lazy          as TL
import qualified Data.Text.Lazy.Encoding as TLE

import           Network.HTTP.Types

import           Servant.Server

failure :: ServerError -> Text -> ServerError
failure err message = err
  { errBody    = TLE.encodeUtf8 (TL.fromStrict message)
  , errHeaders = [(hContentType, TE.encodeUtf8 "text/plain; charset=utf-8")]
  }

unauthorized :: ServerError
unauthorized = failure err401 "Требуется вход"

invalidCredentials :: ServerError
invalidCredentials = failure err401 "Неверный логин или пароль"
