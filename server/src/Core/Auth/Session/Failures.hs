module Core.Auth.Session.Failures where

import           Config.Failures

import           Control.Concurrent.STM
import           Control.Lens

import           Core.Auth.Type

import qualified Data.Map               as M
import           Data.Text              (Text)
import           Data.Time


lockedAt :: UTCTime -> Failure -> Bool
lockedAt now f = attempts f == 0 && now < lockedUntil f


loginAllowedSTM :: AuthStore -> UTCTime -> Text -> STM Bool
loginAllowedSTM st now login = do
  entry <- M.lookup login <$> readTVar (failures st)
  pure $ maybe True (not . lockedAt now) entry

registerFailedSTM :: FailuresConf -> AuthStore -> UTCTime -> Text -> STM ()
registerFailedSTM cfg st now login = do
  modifyTVar' (failures st) (M.alter update login)
  where
    update (Just f) | lockedAt now f = Just f
    update entry =
      let count = maybe 0 attempts entry + 1
      in Just $ if count >= cfg ^. maxAttempts
        then Failure 0 (addUTCTime (cfg ^. lockTime) now)
        else Failure count now

clearFailuresSTM :: AuthStore -> Text -> STM ()
clearFailuresSTM st login = do
  modifyTVar' (failures st) (M.delete login)
