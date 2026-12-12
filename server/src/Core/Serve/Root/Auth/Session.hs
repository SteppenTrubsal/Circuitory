module Core.Serve.Root.Auth.Session where

import           Control.Monad.Reader

import           Core.Api.Headers
import           Core.Api.Root.Auth.Session
import           Core.App.Root.Auth
import           Core.App.Root.Auth.Session
import           Core.Auth
import           Core.Auth.Type             (Me, PasswordChange, toMe)

import           Monad

import           Servant.API
import           Servant.Server


serveSession :: ServerT (NamedRoutes SessionApi) AppSession
serveSession = SessionApi
  { me       = getMe
  , logout   = logout'
  , password = change
  }

getMe :: AppSession Me
getMe = asks (toMe . user . auth)

change :: PasswordChange -> AppSession NoContent
change pc = do
  withEnv auth (changePassword pc)
  pure NoContent

logout' :: AppSession (SetCookieHead NoContent)
logout' = do
  cookie <- withEnv auth signOut
  pure $ addHeader cookie NoContent
