{-# LANGUAGE OverloadedStrings #-}
module App.Session.View where

import           App.Session.Action
import           App.Session.Model
import           App.Type
import           App.Utility

import           Miso.Html.Element
import           Miso.Html.Property


viewSession :: SessionModel -> V () SessionModel SessionAction
viewSession _ = p_ [css "loading", role_ "status"] ["Проверяем вход…"]
