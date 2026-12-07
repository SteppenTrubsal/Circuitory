module Server(launch) where

import           Config

import           Core

launch :: IO ()
launch = loadConf >>= run
