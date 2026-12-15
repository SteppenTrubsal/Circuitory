module Launch where

import           App
import           App.Context

import           Miso

launch :: IO ()
launch = startAppWithContext defaultEvents initContext app
