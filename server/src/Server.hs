module Server(launch) where

import           Config

launch :: IO ()
launch = loadConf >> putStrLn "gg"
