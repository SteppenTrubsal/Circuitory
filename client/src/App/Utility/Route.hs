{-# LANGUAGE OverloadedStrings #-}
module App.Utility.Route where

import           App.Type

import           Control.Lens              ((^.))

import           Data.Aeson                (decodeStrict', encode)
import qualified Data.ByteString           as B
import qualified Data.ByteString.Lazy      as BL
import           Data.Char
import           Data.List                 (find)
import qualified Data.Map.Strict           as M
import           Data.Maybe
import           Data.Text                 (Text)
import qualified Data.Text                 as T
import           Data.Text.Encoding        (decodeUtf8, decodeUtf8With, encodeUtf8)
import           Data.Text.Encoding.Error  (lenientDecode)

import           Miso.Router               (parseURI)
import           Miso.String               (ms)
import           Miso.Subscription.History (pushURI, replaceURI)
import           Miso.Types                (URI (..), fromMisoString)

import           Numeric                   (readHex, showHex)

import           Protocol
import           Protocol.Session


data Section = Section Text Text (Maybe Role)
  deriving (Eq)

roles :: [(Role, Text)]
roles =
  [ (SalesProc, "Менеджер по продажам и закупкам")
  , (ProdLead, "Руководитель производства")
  , (Assembler, "Сборщик")
  , (Quality, "Контролёр качества")
  , (Warehouse, "Кладовщик")
  , (Admin, "Администратор ИС")
  ]

sections :: [(Text, [Section])]
sections =
  [ ("Работа",
      [ Section "orders" "Заказы" Nothing
      , Section "purchases" "Закупки" (Just SalesProc)
      , Section "production" "Производство" (Just ProdLead)
      , Section "assignments" "Мои задания" (Just Assembler)
      , Section "quality" "Контроль качества" (Just Quality)
      , Section "warehouse" "Склад" (Just Warehouse) ])
  , ("Справочники",
      [ Section "clients" "Клиенты" (Just SalesProc)
      , Section "suppliers" "Поставщики" (Just SalesProc)
      , Section "models" "Модели и составы" (Just ProdLead)
      , Section "components" "Компоненты" (Just ProdLead) ])
  , ("Управление", [Section "employees" "Сотрудники" (Just Admin)])
  ]

has :: Me -> Role -> Bool
has me role = elem role $ me ^. mRoleCodes

home :: Me -> Text
home me = maybe "orders" snd $ find (has me . fst) $
  zip (map fst roles) ["orders","production","assignments","quality","warehouse","employees"]

allowed :: Page -> Bool
allowed (Page me parts _) =
  case parts of
    ["orders","new"] -> has me SalesProc
    section:_        ->
      any (any (\(Section path _ role) -> section == path && maybe True (has me) role) . snd) sections
    []               -> False

param :: Page -> Text -> Text
param page key = fromMaybe "" (lookup key $ query page)

parseWork :: Text -> Text -> Maybe WorkRoute
parseWork "job" s    = JobRoute <$> parseNumber s
parseWork "rework" s = ReworkRoute <$> parseNumber s
parseWork _ _        = Nothing

workRoute :: WorkRoute -> (Text,Text)
workRoute (JobRoute key)    = ("job", T.pack (show key))
workRoute (ReworkRoute key) = ("rework", T.pack (show key))

pageAt :: Me -> URI -> Page
pageAt me uri = Page me path params
  where
    path = case filter (not . T.null) (T.splitOn "/" (fromMisoString $ uriPath uri)) of
      []                             -> [home me]
      [x] | elem x ["hello","login"] -> [home me]
      xs                             -> xs
    params = [(fromMisoString k, fromMisoString v) | (k,Just v) <- M.toList (uriQueryString uri)]

go, replace :: Text -> IO ()
go      = either (const (pure ())) pushURI . parseURI . ms
replace = either (const (pure ())) replaceURI . parseURI . ms

decodeSearch :: Text -> Text
decodeSearch = decodeSegment . T.replace "+" " "

decodeSegment :: Text -> Text
decodeSegment = decodeUtf8With lenientDecode . B.pack . decode . B.unpack . encodeUtf8
  where
    decode (37:x:y:xs)
      | [(n,"")] <- readHex (map (toEnum . fromIntegral) [x,y]) = n : decode xs
    decode (x:xs) = x : decode xs
    decode []     = []

encodeParam :: Text -> Text
encodeParam = T.concat . map (escape . toEnum . fromIntegral) . B.unpack . encodeUtf8
  where
    escape c
      | isAsciiLower c || isAsciiUpper c || isDigit c
         || c `elem` ("-._~" :: String) = T.singleton c
      | otherwise = "%" <> T.justifyRight 2 '0' (T.pack (showHex (fromEnum c) ""))

bomPath :: BomAddress -> Text
bomPath (BomAddress model version) =
  "/auth/leader/model/" <> encodeParam model <> "/bom/" <> T.pack (show version)

checkUrl :: WorkRoute -> Text
checkUrl target =
  let (kind,number) = workRoute target
  in "/auth/quality/queue/" <> kind <> "/" <> number

purchaseLink :: PurchaseDraft -> Text
purchaseLink selected = "/purchases/new?parts=" <> encodeParam (decodeUtf8 (BL.toStrict (encode selected)))

purchaseDraft :: Page -> Maybe PurchaseDraft
purchaseDraft page = case param page "parts" of
  ""  -> Just []
  raw -> decodeStrict' (encodeUtf8 (decodeSearch raw))
