module Core.Auth.User
  ( loadUser
  , requireSessionUser
  ) where

import           Core.App.Core
import           Core.Auth.Session
import           Core.Auth.Type
import           Core.Error

import           Data.Maybe
import qualified Data.Set           as S

import           Db.Auth
import           Db.Types.Common
import           Db.Types.Employees (Employee)
import qualified Db.Types.Employees as E
import qualified Db.Types.Roles     as R

import           Monad

import           Protocol.Code      (parseCode)


loadUser :: HasApp env => Id Employee -> App env (Maybe User)
loadUser employe = do
  profile <- db (getActiveProfile employe)
  pure $ toUser <$> profile
  where
    toUser (worker, granted) =
      User
        { userId   = E.id worker
        , fullName = E.full_name worker
        , roles    = S.fromList (mapMaybe (parseCode . R.code) granted)
        }

requireSessionUser :: HasApp env => SessionId -> App env User
requireSessionUser sid = do
  employe <- lookupSession sid >>= maybe (abort unauthorized) pure
  found   <- loadUser employe
  case found of
    Just u  -> pure u
    Nothing -> do
      deleteSession sid
      abort unauthorized
