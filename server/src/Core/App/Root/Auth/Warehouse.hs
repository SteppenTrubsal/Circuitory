{-# LANGUAGE DataKinds #-}
module Core.App.Root.Auth.Warehouse where

import           Core.App.Core
import           Core.App.Root.Auth
import           Core.Auth.Grant
import           Core.Auth.Type

import           Monad

data WarehouseEnv = WarehouseEnv
  { auth    :: AuthEnv
  , granted :: Grant 'Warehouse
  }

instance HasApp WarehouseEnv where
  appEnv = appEnv . auth

type AppWarehouse = App WarehouseEnv
