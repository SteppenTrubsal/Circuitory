{-# LANGUAGE OverloadedStrings #-}
module Core.Auth.Credentials
  ( checkCredentials
  , replacePassword
  ) where

import           Control.Exception
import           Control.Monad
import           Control.Monad.IO.Class

import           Core.App.Core
import           Core.Auth.Session
import           Core.Auth.Type
import           Core.Auth.User
import           Core.Auth.Utilities
import           Core.Error

import           Data.Text                           (Text)
import qualified Data.Text                           as T

import           Db.Types.Common
import           Db.Types.Employees
import           Db.Types.UserAccounts               (UserAccount (employee_id, enabled, password_hash, password_salt), changePassword, findAccount, getAccount)

import           Monad

import           Servant.Server.Internal.ServerError



checkCredentials :: HasApp env => Credentials -> App env User
checkCredentials creds = do
  let login = T.toLower $ T.strip $ username creds

  allowed <- loginAllowed login
  unless allowed $
    abort (failure (ServerError 429 "Too Many Requests" "" [])
                   "Слишком много попыток входа")

  found <- findLoginUser login (password creds)
  case found of
    Nothing -> registerFailure login >> abort invalidCredentials
    Just u  -> clearFailures login >> pure u

findLoginUser :: HasApp env => Text -> Text -> App env (Maybe User)
findLoginUser login supplied =
  do
    account <- db (findAccount login)

    let (salt, expected) = maybe (dummySalt, dummyHash)
          (\a -> (password_salt a, password_hash a)) account

    matches <- liftIO $ evaluate $ verifyPassword supplied salt expected
    case account of
      Just a | matches && enabled a -> loadUser $ employee_id a
      _                             -> pure Nothing



replacePassword :: HasApp env => Id Employee -> PasswordChange -> App env ()
replacePassword employe change = do
  account <- db (getAccount employe) >>= maybe (abort unauthorized) pure

  let valid = verifyPassword (oldPassword change)
                (password_salt account)
                (password_hash account)
  unless valid $ abort (failure err403 "Неверный текущий пароль")

  storeNewPassword employe (newPassword change)

storeNewPassword :: HasApp env => Id Employee -> Text -> App env ()
storeNewPassword employe passwordText = do
  when (T.length passwordText < 8) $
    abort (failure err400 "Пароль должен содержать не менее 8 символов")

  salt <- liftIO newSalt
  digest <- maybe (abort (failure err500 "Не удалось вычислить хеш пароля")) pure
                  (hashPassword passwordText salt)

  void $ db (changePassword employe salt digest)
