module Server where

import           Config

import           Core

launch :: IO ()
launch = loadConf >>= runApp
