{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TypeApplications  #-}
module Core.Serve where

import qualified Control.Exception                   as Ex
import           Control.Monad.Except

import           Core.Api
import           Core.App.Core
import           Core.App.Root
import           Core.Error
import           Core.Serve.Root

import           Data.Proxy

import           Db.Interface.Error

import           Monad

import           Servant.Server

import           Squeal.PostgreSQL.Session.Exception (SQLState (..), SquealException (..))

runRequest :: AppEnv -> AppRoot a -> Handler a
runRequest env act = Handler $ ExceptT $ Ex.try @ServerError $
  runAppIO (mkRequestEnv env) act `Ex.catches`
    [ Ex.Handler (Ex.throwIO . domainError)
    , Ex.Handler (Ex.throwIO . databaseError)
    ]

domainError :: DbError -> ServerError
domainError (RowUnavailable _)     = failure err404 "Запись не найдена"
domainError (InvalidInput msg)     = failure err400 msg
domainError (InvalidOperation msg) = failure err409 msg

databaseError :: SquealException -> ServerError
databaseError (SQLException (SQLState _ code _)) = case code of
  "23505" -> failure err409 "Запись с таким ключом уже существует"
  "23503" -> failure err409 "Связанная запись недоступна"
  "23514" -> failure err409 "Данные нарушают условия операции"
  "22003" -> failure err400 "Число вне допустимого диапазона"
  _       -> failure err500 "Ошибка выполнения запроса"
databaseError _ = failure err500 "Ошибка работы с базой данных"

serveCore :: AppEnv -> Server Api
serveCore env = hoistServer (Proxy @Api) (runRequest env) serveRoot
