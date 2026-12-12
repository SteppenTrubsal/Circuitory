{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE MultiParamTypeClasses #-}
module Core.HTML where

import           Data.ByteString      (ByteString)
import qualified Data.ByteString.Lazy as LBS

import           Servant.API

data HTML
  = HTML

instance Accept HTML where
  contentType _ = "text/html;charset=utf-8"

instance MimeRender HTML ByteString where
  mimeRender _ = LBS.fromStrict
