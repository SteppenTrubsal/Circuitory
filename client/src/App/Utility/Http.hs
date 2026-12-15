{-# LANGUAGE ScopedTypeVariables #-}
{-# LANGUAGE OverloadedStrings   #-}
module App.Utility.Http where

import           App.Context
import           App.Type

import           Control.Exception    (SomeException, try)
import           Control.Lens         (use, (.=))
import           Control.Monad

import           Data.Aeson           (FromJSON, ToJSON, eitherDecodeStrict', encode)
import qualified Data.ByteString.Lazy as B
import           Data.Text            (Text)
import qualified Data.Text            as T
import           Data.Text.Encoding   (decodeUtf8, encodeUtf8)

import           Miso.DSL
import           Miso.Effect          (Effect, modifyContext_)
import           Miso.String          (MisoString, fromMisoString, ms)

import           Protocol


data Request = Request Text Text (Maybe Text)

payload :: ToJSON a => Text -> Text -> a -> Request
payload method path = Request method path . Just . decodeUtf8 . B.toStrict . encode

post :: ToJSON a => Text -> a -> Request
post = payload "POST"

request :: Request -> IO (Result Text)
request req = do
  result <- try $ tryRequest req
  case result of
    Left (_ :: SomeException) -> pure (Left (Failure 0 "Нет связи с сервером"))
    Right reply               -> pure reply

tryRequest :: Request -> IO (Result Text)
tryRequest (Request method path body) = do
  opts <- createWith [("method", ms method :: MisoString)]
  case body of
    Nothing   -> pure ()
    Just cont -> do
      headers <- createWith [("Content-Type","application/json" :: MisoString)]
      jsBody  <- toJSVal (ms cont)
      setProp "headers" (unObject headers) opts
      setProp "body"    jsBody             opts

  response <- await =<< jsg2 "fetch" (ms path) (unObject opts)
  code     <- fromJSValUnchecked =<< response ! "status"
  raw      <- await =<< (response # "text" $ ())
  value    <- fromJSValUnchecked raw :: IO MisoString

  let txt = fromMisoString value :: Text

  pure $
    if code >= 200 && code < 300
      then Right txt
      else Left (Failure code (reason code txt))

reason :: Int -> Text -> Text
reason code msg
  | code == 404
    = "Данные недоступны. Запись или раздел API не найдены."
  | code >= 500
    = "Ошибка сервера. Попробуйте позже."
  | not (T.null msg) && T.length msg < 500
    = msg
  | code == 403
    = "Недостаточно прав"
  | otherwise
    = "Запрос отклонён"

decodeBody :: FromJSON a => Text -> Result a
decodeBody value = case eitherDecodeStrict' (encodeUtf8 value) of
  Left _  -> Left (Failure 0 "Ответ сервера не соответствует формату данных")
  Right a -> Right a

decodeCreated :: Text -> Result DocumentNumber
decodeCreated = fmap (\(Created key) -> key) . decodeBody

readApi :: FromJSON a => Text -> IO (Result a)
readApi path = (>>= decodeBody) <$> request (Request "GET" path Nothing)


handleAccess :: Result a -> Effect AppContext p m action
handleAccess (Left (Failure 401 _)) = modifyContext_ $ do
  authState .= Guest
  notice    .= Nothing

handleAccess (Left (Failure 403 _)) = modifyContext_ $ do
  retried <- use accesRetried
  unless retried $ do
    authState    .= Checking
    accesRetried .= True
    notice       .= Nothing

handleAccess _ = pure ()
