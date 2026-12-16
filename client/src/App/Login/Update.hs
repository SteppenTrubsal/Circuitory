{-# LANGUAGE OverloadedStrings #-}
module App.Login.Update where

import           App.Context
import           App.Login.Action
import           App.Login.Model
import           App.Type
import           App.Utility

import           Control.Lens
import           Control.Monad

import           Data.Text         (Text)

import           Miso.Effect
import           Miso.Subscription

import           Protocol.Session


updateLogin :: LoginAction -> E () LoginModel LoginAction
updateLogin act = do
  case act of
    Prepare      -> prepare
    Prepared uri -> prepared uri
    Username x   -> username x
    Password x   -> password x
    SignIn       -> maybeSignIn
    Finished x   -> finished x


prepare :: E () LoginModel LoginAction
prepare = io $ do
  uri <- getURI
  replace "/login"
  pure (Prepared uri)

prepared :: URI -> E () LoginModel LoginAction
prepared uri = do
  busy     .= False
  err      .= ""
  returnTo ?= uri

username :: Text -> E () LoginModel LoginAction
username n = do
  name .= n
  err  .= ""

password :: Text -> E () LoginModel LoginAction
password p = do
  pwd .= p
  err .= ""

maybeSignIn :: E () LoginModel LoginAction
maybeSignIn = do
  isBusy <- use busy
  unless isBusy signIn

signIn :: E () LoginModel LoginAction
signIn = do
  busy .= True
  err  .= ""

  credentials <- Credentials <$> use name <*> use pwd
  target      <- use returnTo

  io $ do
    response <- request (post "/login" credentials)
    case response >>= decodeBody of
      Right me     -> do
        case target of
          Just uri | uriPath uri `notElem` ["", "hello", "login"] ->
            replaceURI uri
          _ -> replace ("/" <> home me)
        pure (Finished (Right me))
      Left failure -> pure (Finished (Left failure))

finished :: Result Me -> E () LoginModel LoginAction
finished (Left (Failure code message)) = do
  pwd  .= ""
  busy .= False
  err  .= problem
  where
    problem = case code of
      401 -> "Неверный логин или пароль"
      429 -> "Слишком много попыток. Попробуйте позже."
      _   -> message

finished (Right me)                    = do
  busy .= False
  err  .= ""
  modifyContext_ $ do
    authState    .= Authed me
    accesRetried .= False
    notice       .= Nothing
    revision     += 1
