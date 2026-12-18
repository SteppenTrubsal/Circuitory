{-# LANGUAGE OverloadedStrings #-}
module Db.Advanced.Common where

import           Data.List            (find)
import           Data.List.NonEmpty   (NonEmpty, nonEmpty)
import qualified Data.Map.Strict      as Map
import           Data.Text            (Text)

import           Db.Interface
import           Db.Interface.Actions
import           Db.Interface.Error

lookupRow :: Text -> Maybe a -> DbAct a
lookupRow label = require label . pure

matching :: Text -> (a -> Bool) -> [a] -> DbAct a
matching label predicate = lookupRow label . find predicate

-- Строим индекс один раз на выборку, не выполняя запрос для каждой строки.
indexBy :: Ord key => (a -> key) -> [a] -> key -> Maybe a
indexBy key xs = (items Map.!?)
  where items = Map.fromList [(key x, x) | x <- xs]

groupByKey :: Ord key => (a -> key) -> [a] -> key -> [a]
groupByKey key xs = \k -> Map.findWithDefault [] k items
  where items = Map.fromListWith (++) [(key x, [x]) | x <- reverse xs]

documentLines :: [a] -> DbAct (NonEmpty a)
documentLines = maybe (reject "Документ не содержит строк") pure . nonEmpty

-- Чтение, чистая проверка и запись в одном Serializable-снимке.
decide :: DbAct a -> (a -> Either DbError b) -> (b -> DbAct c) -> DbAct (Either DbError c)
decide load decideChange save = do
  current <- load
  traverse save (decideChange current)
