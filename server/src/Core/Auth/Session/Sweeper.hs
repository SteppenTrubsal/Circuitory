module Core.Auth.Session.Sweeper where

import           Control.Concurrent
import           Control.Concurrent.STM
import           Control.Exception
import           Control.Monad
import           Control.Monad.Reader

import           Core.App.Core
import           Core.Auth.Type
import           Core.Auth.Utilities

import qualified Data.Map               as M
import           Data.Time

import           Monad


withSessionSweeper :: AppCore a -> AppCore a
withSessionSweeper action = do
  env   <- ask
  table <- sessions <$> authStore

  let sweep = forever $ do
        threadDelay (5 * 60 * 1000000)
        now <- getCurrentTime
        atomically $ modifyTVar' table (M.filter ((> now) . expires))

  liftIO $ bracket (forkIO sweep) killThread (const (runAppIO env action))
