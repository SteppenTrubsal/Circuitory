{-# LANGUAGE OverloadedStrings #-}
module Main (main) where

import           Config           (HasConfig (getConfig), common, port)
import           Control.Lens     ((^.))
import           Control.Monad    (unless)
import           Data.Yaml        (decodeEither', prettyPrintParseException)
import           Env              (AppDeps (..), getApp, mkEnv)
import           Http             (HasHttp (getApplication))
import           Network.Wai      (defaultRequest)
import           Network.Wai.Test (Session, assertBody, assertStatus, request, runSession, setPath)

main :: IO ()
main = do
  config <- either (fail . prettyPrintParseException) pure $
    decodeEither' "common:\n  port: 4321\n"
  let env = mkEnv (AppDeps config)
  unless (getConfig (getApp env) ^. common . port == 4321) $
    fail "AppEnv did not preserve the configured port"
  runSession checkRoutes (getApplication env)

checkRoutes :: Session ()
checkRoutes = do
  health <- request (setPath defaultRequest "/health")
  assertStatus 204 health
  assertBody "" health
  missing <- request (setPath defaultRequest "/missing")
  assertStatus 404 missing
