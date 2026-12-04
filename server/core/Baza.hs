module Baza(BasicApp, mkBasic) where

import           Baza.Env
import           Baza.Monad

runBasic :: BasicApp ()
runBasic = do
  cfg <- getConf
  app <- getApplication

