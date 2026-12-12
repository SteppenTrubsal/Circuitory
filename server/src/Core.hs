module Core where

import           Config
import           Config.Common

import           Control.Exception
import           Control.Lens

import           Core.App
import           Core.App.Core
import           Core.Auth.Session.Sweeper
import           Core.Deps

import           Monad

import           Squeal.PostgreSQL         (destroyConnectionPool)

run :: Config -> IO ()
run cfg =
  wrap deps $ \env -> do

    putStrLn $ "Running app on: " <> show (env ^. conf . common . port)

    runAppIO env (withSessionSweeper runServer)

  where
    deps = AppDeps cfg

wrap :: AppDeps -> (AppEnv -> IO ()) -> IO ()
wrap deps = bracket (initEnv deps) (destroyConnectionPool . view pool)
