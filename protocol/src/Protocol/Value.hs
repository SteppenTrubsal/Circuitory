{-# LANGUAGE DerivingStrategies         #-}
{-# LANGUAGE GeneralizedNewtypeDeriving #-}
{-# LANGUAGE OverloadedStrings          #-}
module Protocol.Value where

import           Data.Aeson
import           Data.Char
import           Data.Fixed
import           Data.Int
import           Data.Text       (Text)
import qualified Data.Text       as T
import           Data.Time

import           Numeric.Natural

import           Text.Read


newtype DocumentNumber
  = DocumentNumber Int64
  deriving newtype (Eq, Ord, Show, ToJSON)

parseNumber :: Text -> Maybe DocumentNumber
parseNumber raw = do
  n <- readMaybe (T.unpack raw)
  if n > 0 && T.pack (show n) == raw
    then Just (DocumentNumber n)
    else Nothing

instance FromJSON DocumentNumber where
  parseJSON val = do
    n <- parseJSON val
    if n > 0
      then pure (DocumentNumber n)
      else fail "Expected a positive document number"


newtype Money
  = Money (Fixed E2)
  deriving newtype (Eq, Ord)

newtype Quantity
  = Quantity (Fixed E3)
  deriving newtype (Eq, Ord)

moneyFromCents :: Natural -> Money
moneyFromCents = Money . MkFixed . toInteger

quantityFromThousandths :: Natural -> Quantity
quantityFromThousandths = Quantity . MkFixed . toInteger

isPositive :: Quantity -> Bool
isPositive (Quantity n) = n > 0

parseDecimal :: Int -> Text -> Maybe Natural
parseDecimal scale input =
  case T.splitOn "." input of
    [whole] | digits whole -> scaled whole ""
    [whole, fraction] | digits whole && digits fraction && T.length fraction <= scale ->
      scaled whole fraction
    _ -> Nothing
  where
    digits x = not (T.null x) && T.all isDigit x
    scaled whole fraction = readMaybe (T.unpack (whole <> T.justifyLeft scale '0' fraction))

parseMoney :: Text -> Maybe Money
parseMoney = fmap moneyFromCents . parseDecimal 2

parseQuantity :: Text -> Maybe Quantity
parseQuantity = fmap quantityFromThousandths . parseDecimal 3

moneyText :: Money -> Text
moneyText (Money x) = T.pack (showFixed False x)

quantityText :: Quantity -> Text
quantityText (Quantity x) = T.pack (showFixed False x)


instance FromJSON Money where
  parseJSON
    = withText "Money" $
      maybe (fail "Expected a price with at most two decimal places") pure . parseMoney

instance ToJSON Money where
  toJSON = toJSON . moneyText

instance FromJSON Quantity where
  parseJSON
    = withText "Quantity" $
      maybe (fail "Expected a quantity with at most three decimal places") pure . parseQuantity

instance ToJSON Quantity where
  toJSON = toJSON . quantityText


newtype Timestamp
  = Timestamp ZonedTime
  deriving newtype (FromJSON, ToJSON)

instance Eq Timestamp where
  Timestamp (ZonedTime a zoneA) == Timestamp (ZonedTime b zoneB) =
    a == b && timeZoneMinutes zoneA == timeZoneMinutes zoneB

localTimestamp :: Timestamp -> LocalTime
localTimestamp (Timestamp z) = zonedTimeToLocalTime z
