{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE TypeOperators      #-}
{-# LANGUAGE DataKinds          #-}
module Core.Api.Root.Auth.Session where

import           Core.Api.Headers

import           GHC.Generics

import           Protocol.Session (Me, PasswordChange)

import           Servant.API

data SessionApi mode = SessionApi
  { me       :: mode :- Get '[JSON] Me
  , logout   :: mode :- Verb 'DELETE 204 '[JSON] (SetCookieHead NoContent)
  , password :: mode :- "password" :> ReqBody '[JSON] PasswordChange :> Verb 'PUT 204 '[JSON] NoContent
  }
  deriving stock (Generic)
