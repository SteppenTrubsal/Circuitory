module Core.Auth.Type.Session.Store where

import           Control.Concurrent.STM.TVar

import           Core.Auth.Type.Session.Failure
import           Core.Auth.Type.Session.Session

import           Data.Map                       (Map)
import qualified Data.Map                       as M
import           Data.Text                      (Text)


data AuthStore = AuthStore
  { sessions :: TVar (Map SessionId Session)
  , failures :: TVar (Map Text Failure)
  }

newAuthStore :: IO AuthStore
newAuthStore = AuthStore <$> newTVarIO M.empty <*> newTVarIO M.empty
