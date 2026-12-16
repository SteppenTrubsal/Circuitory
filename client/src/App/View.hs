{-# LANGUAGE OverloadedStrings #-}
module App.View where

import           App.Action
import           App.Context
import           App.Login
import           App.Model
import           App.Router
import           App.Session
import           App.Type
import           App.Utility

import           Control.Lens

import           Data.Text         (Text)

import           Miso.Html.Element
import           Miso.Types

viewApp :: AppModel -> V () AppModel AppAction
viewApp _ = vcontext $ \c -> div_ []
  [ viewAuth (c ^. authState) (c ^. revision)
  , viewNotice (c ^. notice)
  ]

viewAuth :: SessionState -> Int -> V () AppModel AppAction
viewAuth Checking _          = "session" +> session
viewAuth (Unavailable msg) _ = err msg
viewAuth Guest _             = "login" +> login
viewAuth (Authed me) r       = mountWithProps_ (ms ("router-" <> str r)) me router

viewNotice :: Maybe Text -> V () AppModel AppAction
viewNotice Nothing    = blank
viewNotice (Just msg) = note msg


err :: Text -> V () AppModel AppAction
err msg = box "auth" [box "panel" [alert msg,button "Повторить" Retry]]

note :: Text -> V () AppModel AppAction
note msg = box "toast" [txt msg, button "Закрыть" Dismiss]
