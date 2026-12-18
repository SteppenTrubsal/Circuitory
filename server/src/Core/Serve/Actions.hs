{-# LANGUAGE OverloadedStrings #-}
module Core.Serve.Actions where

import           Control.Monad.Reader

import           Core.App.Core
import           Core.App.Root.Auth     (AuthEnv, user)
import           Core.Auth.Type         (userId)

import           Data.Int               (Int64)
import           Data.Text              (Text)
import           Data.Time              (Day, TimeZone, getCurrentTimeZone, getZonedTime, localDay, zonedTimeToLocalTime)

import           Db                     (DbAct)
import           Db.Advanced.Common     (decide)
import qualified Db.Advanced.Production as D
import           Db.Interface.Error     (DbError (..))
import           Db.Types.Common
import           Db.Types.Employees     (Employee)

import           Logic                  (Result)

import           Monad

import           Servant.API            (NoContent (..))

actor :: (env -> AuthEnv) -> App env (Id Employee)
actor env = asks (userId . user . env)

zone :: App env TimeZone
zone = liftIO getCurrentTimeZone

today :: App env Day
today = liftIO (localDay . zonedTimeToLocalTime <$> getZonedTime)

validated :: Result a -> App env a
validated = either abort pure

change :: HasApp env => DbAct a -> (a -> Result b) -> (b -> DbAct c) -> App env c
change load rule save = db (decide load rule save) >>= validated

done :: App env a -> App env NoContent
done action = NoContent <$ action

workKey :: Text -> Int64 -> App env D.Target
workKey "job" n    = pure (Left $ Id n)
workKey "rework" n = pure (Right $ Id n)
workKey _ _        = abort (RowUnavailable "Вид задания")
