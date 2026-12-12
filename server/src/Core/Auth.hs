module Core.Auth
  ( AuthStore, newAuthStore
  , signIn, signOut, authentificate, changePassword
  ) where

import           Control.Monad.Reader

import           Core.App.Root
import           Core.App.Root.Auth
import           Core.Auth.Cookie
import           Core.Auth.Credentials
import           Core.Auth.Session
import           Core.Auth.Type
import           Core.Auth.User
import           Core.Combinator
import           Core.Error

import           Monad

import           Web.Cookie            (SetCookie)


signIn :: Credentials -> AppRoot (SetCookie, User)
signIn creds = do
  u              <- checkCredentials creds
  (sessId, sess) <- createSession (userId u)
  cfg            <- sessionSettings
  pure (issueSessionCookie cfg sessId (deadline sess), u)

authentificate :: CookieJar -> AppRoot AuthEnv
authentificate jar = do
  sessionId <- either (const (abort unauthorized)) pure (getSessionId jar)
  u         <- requireSessionUser sessionId
  rootEnv   <- ask
  pure (AuthEnv rootEnv u sessionId)

signOut :: AppAuth SetCookie
signOut =  do
  current <- asks sid
  deleteSession current
  clearSessionCookie <$> sessionSettings

changePassword :: PasswordChange -> AppAuth ()
changePassword change = do
  employe <- asks (userId . user)
  current  <- asks sid
  replacePassword employe change
  killOtherSessions employe current
