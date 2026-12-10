module Core.Auth.Session.Stm where

import           Config.Cookies

import           Control.Concurrent.STM
import           Control.Lens

import           Core.Auth.Type

import qualified Data.Map               as M
import           Data.Time

import           Db.Types.Common
import           Db.Types.Employees


insertSSTM :: AuthStore -> SessionId -> Session -> STM Bool
insertSSTM st sid session = do
  entries <- readTVar table
  if M.member sid entries
    then pure False
    else do
      writeTVar table $! M.insert sid session entries
      pure True
  where
    table = sessions st

lookupAndRenewSSTM :: AuthStore -> CookieConf -> UTCTime -> SessionId -> STM (Maybe (Id Employee))
lookupAndRenewSSTM st cfg now sid = do
  entries <- readTVar table
  case M.lookup sid entries of
    Nothing      -> pure Nothing
    Just session ->
      case renewSession cfg now session of
        Nothing      -> do
          writeTVar table $! M.delete sid entries
          pure Nothing
        Just renewed -> do
          writeTVar table $! M.insert sid renewed entries
          pure (Just (owner renewed))
  where
    table = sessions st

renewSession :: CookieConf -> UTCTime -> Session -> Maybe Session
renewSession cfg now session
  | now >= expires session = Nothing
  | otherwise              =
    Just $ session { expires = min (deadline session) extended}
  where
    extended = max (expires session) (addUTCTime (cfg ^. idleTimeout) now)

newSessionAt :: CookieConf -> UTCTime -> Id Employee -> Session
newSessionAt cfg now employe = Session
  { owner    = employe
  , expires  = min limit (addUTCTime (cfg ^. idleTimeout) now)
  , deadline = limit
  }
  where
    limit = addUTCTime (cfg ^. maxAge) now

deleteSSTM :: AuthStore -> SessionId -> STM ()
deleteSSTM st sid =
  modifyTVar' table $ M.delete sid
  where
    table = sessions st

deleteOtherSSTM :: AuthStore -> SessionId -> Id Employee -> STM ()
deleteOtherSSTM st cur emp =
  modifyTVar' table $
    M.filterWithKey (\sid ses -> sid == cur || owner ses /= emp)
  where
    table = sessions st
