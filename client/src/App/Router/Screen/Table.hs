{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Table where

import           App.Router.Screen.Table.Type
import           App.Type
import           App.Utility

import           Data.Text                    (Text)
import qualified Data.Text                    as T

import           Miso.Html.Property           (placeholder_, title_)

options :: [Text] -> [(Text, Text)]
options codes = ("","Все") : filter ((`elem` codes) . fst) statuses

openOptions :: [Text] -> [(Text, Text)]
openOptions codes = ("","Открытые") : ("all","Все") : drop 1 (options codes)


listing :: Filters -> (FilterAction -> a) -> a -> Text -> [(Text,Text)] -> Bool
        -> [Text] -> [(Text,Text,Bool,[V p m a])] -> V p m a
listing f emit reload message choices dates labels rows =
  box "panel registry"
    [ box "tools"
      [ input "search" (search f) (emit . Search) [placeholder_ "Поиск по списку", title_ "Поиск"]
      , if null choices then blank else select (choice f) choices (emit . Choose)
      , if dates then check "Только просроченные" (onlyLate f) (emit ToggleLate) else blank
      , button "Обновить" reload
      ]
    , if null rows then empty message
        else if null visible
            then box "empty"
              [ hint "По этим условиям ничего нет"
              , button "Сбросить фильтры" (emit Reset)
              ]
        else table labels visible
  , hint ("Показано " <> str (length visible) <> " из " <> str (length rows)) ]
  where
    visible =
      [ cells
      | (haystack,code,late,cells) <- rows
      , T.toCaseFold (T.strip (search f)) `T.isInfixOf` T.toCaseFold haystack
      , not (onlyLate f) || late
      , case choice f of
          ""    -> lookup "" choices /= Just "Открытые" || notElem code ["completed","cancelled","received"]
          "all" -> True
          c     -> c == code
      ]
