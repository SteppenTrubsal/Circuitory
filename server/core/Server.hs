module Server where
import           Baza

import           Config

import           Core

launch :: IO ()
launch = loadConf >>= runApp

runApp :: Config -> IO ()
runApp cfg = runAppIO basic runBasic
  where
    basic = mkBasic $ AppDeps cfg
