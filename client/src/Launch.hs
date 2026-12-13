module Launch where

import           App

import           Miso

launch :: IO ()
launch = startApp defaultEvents app
