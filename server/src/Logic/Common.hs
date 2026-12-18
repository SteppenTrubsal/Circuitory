{-# LANGUAGE OverloadedStrings #-}
module Logic.Common where

import           Control.Monad         (unless)

import           Data.Fixed            (Fixed (MkFixed))
import           Data.Int              (Int32)
import           Data.List             (find)
import           Data.Scientific       (Scientific, scientific)
import qualified Data.Set              as Set
import           Data.Text             (Text)
import qualified Data.Text             as T
import           Data.Time             (TimeZone, UTCTime, utcToZonedTime)

import           Db.Interface.Error    (DbError (..))
import           Db.Types.Common       (Id (..))
import qualified Db.Types.DeviceModels as Model

import qualified Protocol              as P

type Result = Either DbError

invalid :: Text -> Result a
invalid = Left . InvalidInput

reject :: Text -> Result a
reject = Left . InvalidOperation

findRow :: Text -> (a -> Bool) -> [a] -> Result a
findRow label predicate = maybe (Left $ RowUnavailable label) Right . find predicate

number :: Id a -> P.DocumentNumber
number = P.DocumentNumber . unId

created :: Id a -> P.Created
created = P.Created . number

handle :: Id a -> Text
handle = T.pack . show . unId

entryId :: Text -> Result (Id a)
entryId raw = case P.parseNumber raw of
  Just (P.DocumentNumber n) -> pure (Id n)
  Nothing                   -> invalid "Некорректный идентификатор записи"

timestamp :: TimeZone -> UTCTime -> P.Timestamp
timestamp zone = P.Timestamp . utcToZonedTime zone

device :: Model.DeviceModel -> P.Device
device m = P.Device (Model.code m) (Model.name m)

ensure :: Bool -> Text -> Result ()
ensure ok = unless ok . reject

validate :: Bool -> Text -> Result ()
validate ok = unless ok . invalid

required :: Text -> Result Text
required raw = do
  let value = T.strip raw
  validate (not $ T.null value) "Заполните обязательные поля"
  pure value

optionalText :: Maybe Text -> Maybe Text
optionalText raw = do
  value <- T.strip <$> raw
  if T.null value then Nothing else Just value

unique :: Ord a => [a] -> Result ()
unique keys = validate (Set.size (Set.fromList keys) == length keys) "Позиции не должны повторяться"

positive :: Int -> Result Int32
positive n = do
  validate (n > 0 && n <= fromIntegral (maxBound :: Int32)) "Требуется положительное целое число в пределах integer"
  pure (fromIntegral n)

quantity :: Scientific -> P.Quantity
quantity n = P.Quantity (MkFixed $ round (n * 1000))

money :: Scientific -> P.Money
money n = P.Money (MkFixed $ floor (n * 100 + 0.5))

amount :: P.Quantity -> Result Scientific
amount (P.Quantity (MkFixed n)) = do
  validate (n > 0 && n < 10^(14 :: Int)) "Количество вне допустимого диапазона"
  pure (scientific n (-3))

price :: P.Money -> Result Scientific
price (P.Money (MkFixed n)) = do
  validate (n >= 0 && n < 10^(14 :: Int)) "Цена вне допустимого диапазона"
  pure (scientific n (-2))

total :: Foldable f => f P.Money -> P.Money
total = P.Money . foldr (\(P.Money m) acc -> m + acc) 0
