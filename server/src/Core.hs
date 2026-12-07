module Core where

import           Config
import           Config.Common

import           Control.Lens

import           Core.App
import           Core.App.Core
import           Core.Deps

import           Monad

run :: Config -> IO ()
run cfg = do
  let
    deps = AppDeps cfg
    env  = mkEnv deps

  _ <- putStrLn $ "Running app on: " <> show (env ^. conf . common . port)

  runAppIO env runServer
