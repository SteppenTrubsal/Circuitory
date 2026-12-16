{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Editor.Utility where

import           App.Router.Screen.Editor.Type
import           App.Type
import           App.Utility

import           Data.List.NonEmpty            (NonEmpty, nonEmpty)
import qualified Data.Map                      as M
import           Data.Text                     (Text)
import qualified Data.Text                     as T
import           Data.Time
import           Data.Time.Format.ISO8601

import           Protocol

import           Text.Read


value :: Values -> Text -> Text
value values key = M.findWithDefault "" key values

trim :: Values -> Text -> Text
trim v key = T.strip (value v key)

optional :: Values -> Text -> Maybe Text
optional v k = case T.strip (value v k) of
  "" -> Nothing
  x  -> Just x

selectedValue :: Values -> Text -> Either Text Text
selectedValue v key = maybe (Left "Выберите запись из списка") Right (optional v key)

calendarDay :: Values -> Text -> Either Text Day
calendarDay v key = maybe (Left "Проверьте дату") Right (iso8601ParseM (T.unpack (value v key)))

integerField :: Values -> Text -> Either Text Int
integerField v key = case readMaybe (T.unpack (value v key)) of
  Just n | n >= 0 && n <= toInteger (maxBound :: Int) -> Right (fromInteger n)
  _                                                   -> Left "Введите неотрицательное целое число"

quantityField :: Values -> Text -> Either Text Quantity
quantityField v key = maybe (Left "Проверьте количество") Right (parseQuantity (amount v key))

priceField :: Values -> Text -> Either Text Money
priceField v key = maybe (Left "Проверьте цену") Right (parseMoney (amount v key))

documentRows :: [Values] -> Either Text (NonEmpty Values)
documentRows = maybe (Left "Добавьте хотя бы одну позицию") Right . nonEmpty

amount :: Values -> Text -> Text
amount v key = T.replace "," "." (value v key)

draftOf :: [(Text,Text)] -> Draft
draftOf pairs = Draft (M.fromList pairs) []

initialEditor :: Form -> Editor
initialEditor form = Editor (seed form) Loading (standalone form) False ""

change :: Edit -> Draft -> Draft
change (Set Nothing k x) (Draft v rows) = Draft (M.insert k x v) rows
change (Set (Just pos) k x) (Draft v rows) = Draft v
  [if i == pos then M.insert k x row else row | (i,row) <- zip [0..] rows]
change Append (Draft v rows) = Draft v (rows ++ [M.empty])
change (Remove pos) (Draft v rows) = Draft v (take pos rows ++ drop (pos+1) rows)
change _ d = d

createdDocument :: Text -> Destination
createdDocument prefix _ response = GoTo . (prefix <>) . T.pack . show <$> decodeCreated response

emptyEditor :: Editor
emptyEditor = Editor
  { draft   = draftOf []
  , layout  = Loading
  , opened  = False
  , busy    = False
  , message = ""
  }
