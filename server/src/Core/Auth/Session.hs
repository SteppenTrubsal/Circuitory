module Core.Auth.Session where

import           Config
import           Config.Cookies

import           Control.Concurrent.STM
import           Control.Lens
import           Control.Monad.Reader

import           Core.App.Core
import           Core.Auth.Session.Stm
import           Core.Auth.Type
import           Core.Auth.Utilities

import           Data.Time

import           Db.Types.Common
import           Db.Types.Employees

import           Monad

sessionSettings :: HasApp env => App env CookieConf
sessionSettings = asks (view (conf . cookies) . appEnv)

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
