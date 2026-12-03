module Server where

import           App

import           Config

launch :: IO ()
launch = loadConf >>= runApp
