{-# LANGUAGE OverloadedStrings #-}
module App.Router.Utility where

import           App.Type
import           App.Utility.Route
import           App.Utility.Ui

import           Data.Maybe
import           Data.Text          (Text)

import           Miso.Html.Element  hiding (data_)
import           Miso.Html.Property
import           Miso.Types

import           Protocol


sidebar :: Page -> V p m a
sidebar page
  = aside_ [css "sidebar"] $ sidenav page

sidenav :: Page -> [V p m a]
sidenav page
  = [ nav_ [] (h2_ [] [txt caption] : map item entries)
    | (caption,group) <- sections
    , let entries = [s | s@(Section _ _ role) <- group, maybe True (has (user page)) role]
    , not (null entries)
    ]
  where
    item (Section path label _) = a_
      [ href_ (ms ("/" <> path))
      , data_ "spa" ""
      , css (if take 1 (segments page) == [path] then "current" else "")
      ]
      [ txt label
      ]

denied :: V p m a
denied = panel "Раздел недоступен" [link "/orders" "К заказам"]


notFound :: V p m a
notFound = panel "Страница не найдена" [link "/orders" "К заказам"]

back :: Text -> Text -> [V p m a] -> V p m a
back url name children = vfrag (link url ("<-" <> name) : children)

selectedTab :: Page -> Text -> Text
selectedTab page fallback = fromMaybe fallback (lookup "tab" (query page))

orderFilter :: Page -> Text -> V p m a
orderFilter page url = case parseNumber (param page "orderNumber") of
  Just number -> link url ("Заказ №" <> str number <> " ×")
  Nothing     -> blank

tabBase :: Page -> Text -> Text
tabBase page url = case parseNumber (param page "orderNumber") of
  Just number -> url <> "?orderNumber=" <> str number <> "&tab="
  Nothing     -> url <> "?tab="

