module Baza (BasicApp, mkBasic, runBasic) where

import           Baza.Class           (getConf)
import           Baza.Env             (mkBasic)
import           Baza.Monad           (BasicApp)

import           Control.Monad.Reader (asks, liftIO)

import           Http                 (getApplication, runHttp)

runBasic :: BasicApp ()
runBasic = do
  cfg <- asks getConf
  app <- getApplication
  liftIO $ runHttp cfg app

