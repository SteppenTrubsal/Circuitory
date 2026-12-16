{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Editor.Fields
  ( editorField
  , validate
  ) where

import           App.Router.Screen.Editor.Type
import           App.Router.Screen.Editor.Utility
import           App.Type
import           App.Utility

import           Data.List
import           Data.Text                        (Text)
import qualified Data.Text                        as T

import           Miso.Html.Property
import           Miso.Types

import           Protocol                         (isPositive)


editorField :: (Edit -> a) -> Maybe Int -> Values -> Field -> V p m a
editorField emit _ _ (UnavailableList label (Failure _ problem)) = unavailable emit problem label
editorField emit pos v (Entry key label kind required)           = entry emit pos v key label kind required
editorField emit pos v (Pick key label choices)                  = pick emit pos v key label choices
editorField emit pos v (Toggle key label)                        = toggle emit pos v key label
editorField _ _ _ (Fixed label val)                              = fixed label val

unavailable :: (Edit -> a) -> Text -> Text -> V p m a
unavailable emit problem label =
  box "picker"
    [ hint (label <> " · " <> problem)
    , button "Обновить список" (emit Reload)
    ]

entry :: (Edit -> a) -> Maybe Int -> Values -> Text -> Text -> Text -> Bool -> V p m a
entry emit pos v key label kind req =
  field (label <> if req then " *" else "") $
    input (inputKind kind) (value v key) (set key) (required_ req : rules kind)
  where
    inputKind kind'
      | kind' `elem` ["decimal","price","login"] = "text"
      | kind' `elem` ["cycles","count"] = "number"
      | otherwise = kind'

    set k = emit . Set pos k

pick :: (Edit -> a) -> Maybe Int -> Values -> Text -> Text -> Choices -> V p m a
pick emit pos v key label choices =
  box "picker"
    [ if length choices < 6
        then blank
        else input "search" searchText (set searchKey)
          [placeholder_ (ms ("Поиск · " <> label)),title_ (ms ("Поиск · " <> label))]
    , field (label <> " *") $ select (value v key)
          (("","Выберите..."):filter matches choices) (set key)
    ]
  where
    set k = emit . Set pos k
    searchKey = key <> ".search"
    searchText = value v searchKey
    matches (k,name) = k == value v key || T.toCaseFold searchText `T.isInfixOf` T.toCaseFold name

toggle :: (Edit -> a) -> Maybe Int -> Values -> Text -> Text -> V p m a
toggle emit pos v key label
  = check label enabled (set key (if enabled then "false" else "true"))
  where
    enabled = value v key == "true"
    set k = emit . Set pos k

fixed :: Text -> Text -> V p m a
fixed label val = facts [(label,val)]

rules :: Text -> [Attribute model action]
rules "number"   = [min_ "1",step_ "1"]
rules "count"    = [min_ "0",step_ "1"]
rules "login"    = [pattern_ "[a-z0-9._\\-]{3,64}",autocomplete_ "username"]
rules "cycles"   = [min_ "0",max_ "10",step_ "1"]
rules "decimal"  = [pattern_ "[0-9]+([.,][0-9]{1,3})?",placeholder_ "0,000"]
rules "price"    = [pattern_ "[0-9]+([.,][0-9]{1,2})?",placeholder_ "0,00"]
rules "email"    = [pattern_ "[^@ ]+@[^@ ]+[.][^@ ]+"]
rules "password" = [autocomplete_ "new-password"]
rules _          = []


validate :: Layout -> Draft -> Maybe Text
validate (Layout top repeated) (Draft v rows) =
  case valStr of
    problem:_ -> Just problem
    _         -> Nothing
  where
    valStr
      =  validateRow top v
      ++ missing top repeated rows
      ++ concatMap (validateRow repeated) rows
      ++ duplicates repeated rows
    validateRow fs values = concatMap (valRow values) fs

missing :: [Field] -> [Field] -> [Values] -> [Text]
missing top repeated rows =
  ["Добавьте хотя бы одну позицию" | null rows, not (null top), not (null repeated)]

duplicates :: [Field] -> [Values] -> [Text]
duplicates repeated rows =
  [ "Позиции не должны повторяться"
  | Pick k _ _ <- repeated
  , let selections = map (`value` k) rows
  , length (nub selections) /= length selections
  ]

valRow :: Values -> Field -> [Text]
valRow _ (UnavailableList label _) =
  ["Сначала загрузите список «" <> label <> "»"]

valRow values (Pick key label options) =
  ["Выберите значение поля «" <> label <> "»" | lookup (value values key) options == Nothing]

valRow values (Entry key label kind required)
  | required && T.null (T.strip raw) = ["Заполните поле «" <> label <> "»"]
  | otherwise = case kind of
      "number"   -> checkInteger (> 0)
      "count"    -> checkInteger (>= 0)
      "cycles"   -> checkInteger (<= 10)
      "price"    -> case priceField values key of
        Left _  -> ["Проверьте цену в поле «" <> label <> "»"]
        Right _ -> []
      "decimal"  -> case quantityField values key of
        Left problem -> [problem]
        Right q      -> [label <> " должно быть больше нуля" | not (isPositive q)]
      "date"     -> case calendarDay values key of
        Left problem -> [problem]
        Right _      -> []
      "password" -> ["Введите не менее 8 символов" | T.length raw < 8]
      _          -> []
  where
    raw = value values key

    checkInteger valid = case integerField values key of
      Right n | T.all (\c -> '0' <= c && c <= '9') raw && valid n -> []
      _                                                           -> ["Проверьте поле «" <> label <> "»"]

valRow _ (Toggle _ _) = []
valRow _ (Fixed _ _)  = []
