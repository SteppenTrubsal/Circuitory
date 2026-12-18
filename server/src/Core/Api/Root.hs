{-# LANGUAGE DataKinds          #-}
{-# LANGUAGE TypeOperators      #-}
{-# LANGUAGE DeriveGeneric      #-}
module Core.Api.Root where

import           Core.Api.Headers
import           Core.Api.Root.Auth
import           Core.Combinator
import           Core.HTML

import           Data.ByteString    (ByteString)

import           GHC.Generics

import           Protocol.Session   (Credentials, Me)

import           Servant.API

data RootApi mode = RootApi
  { auth   :: mode :- "auth" :> Cookies :> NamedRoutes AuthApi
  , login  :: mode :- "login" :> ReqBody '[JSON] Credentials :> Post '[JSON] (SetCookieHead Me)
  , assets :: mode :- "assets" :> Raw
  , hello  :: mode :- "hello" :> Get '[HTML] ByteString
  }
  deriving (Generic)
