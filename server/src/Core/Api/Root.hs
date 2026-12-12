{-# LANGUAGE DataKinds          #-}
{-# LANGUAGE TypeOperators      #-}
{-# LANGUAGE DeriveGeneric      #-}
module Core.Api.Root where

import           Core.Api.Headers
import           Core.Api.Root.Auth
import           Core.Auth.Type
import           Core.Combinator

import           GHC.Generics

import           Servant.API

data RootApi mode = RootApi
  { auth  :: mode :- "auth" :> Cookies :> NamedRoutes AuthApi
  , login :: mode :- "login" :> ReqBody '[JSON] Credentials :> Post '[JSON] (SetCookieHead Me)
  }
  deriving (Generic)
