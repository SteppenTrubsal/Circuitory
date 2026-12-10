module Core.Auth.Session where

import           Config
import           Config.Cookies
import           Config.Failures

import           Control.Concurrent.STM
import           Control.Lens
import           Control.Monad.Reader

import           Core.App.Core
import           Core.Auth.Session.Failures
import           Core.Auth.Session.Stm
import           Core.Auth.Type
import           Core.Auth.Utilities

import           Data.Text                  (Text)
import           Data.Time

import           Db.Types.Common
import           Db.Types.Employees

import           Monad

sessionSettings :: HasApp env => App env CookieConf
sessionSettings = asks (view (conf . cookies) . appEnv)

failuresSettings :: HasApp env => App env FailuresConf
failuresSettings = asks (view (conf . failure) . appEnv)

createSession :: HasApp env => Id Employee -> App env (SessionId, Session)
createSession employe = do
  cfg <- sessionSettings
  st  <- authStore
  sid <- liftIO newToken
  now <- liftIO getCurrentTime

  let session = newSessionAt cfg now employe

  inserted <- liftIO $ atomically $ insertSSTM st sid session

  if inserted
    then pure (sid, session)
    else createSession employe

lookupSession :: HasApp env => SessionId -> App env (Maybe (Id Employee))
lookupSession sid = do
  cfg <- sessionSettings
  st  <- authStore
  now <- liftIO getCurrentTime

  liftIO $ atomically $ lookupAndRenewSSTM st cfg now sid


deleteSession :: HasApp env => SessionId -> App env ()
deleteSession sid = do
  st <- authStore
  liftIO $ atomically $ deleteSSTM st sid

killOtherSessions :: HasApp env => Id Employee -> SessionId -> App env ()
killOtherSessions employe current = do
  st <- authStore
  liftIO $ atomically $ deleteOtherSSTM st current employe


loginAllowed :: HasApp env => Text -> App env Bool
loginAllowed login = do
  st  <- authStore
  now <- liftIO getCurrentTime
  liftIO $ atomically $ loginAllowedSTM st now login

registerFailure :: HasApp env => Text -> App env ()
registerFailure login = do
  st  <- authStore
  cfg <- failuresSettings
  now <- liftIO getCurrentTime
  liftIO $ atomically $ registerFailedSTM cfg st now login

clearFailures :: HasApp env => Text -> App env ()
clearFailures login = do
  st  <- authStore
  liftIO $ atomically $ clearFailuresSTM st login
