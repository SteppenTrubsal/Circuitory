{-# LANGUAGE DataKinds #-}
module Core.App.Root.Auth.Sales where

import           Core.App.Core
import           Core.App.Root.Auth
import           Core.Auth.Grant
import           Core.Auth.Type

import           Monad

data SalesEnv = SalesEnv
  { auth    :: AuthEnv
  , granted :: Grant 'SalesProc
  }

instance HasApp SalesEnv where
  appEnv = appEnv . auth

type AppSales = App SalesEnv
