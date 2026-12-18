module Core.Serve.Root.Auth.Admin where

import           Core.Api.Root.Auth.Admin
import           Core.App.Core
import           Core.App.Root.Auth.Admin
import           Core.Auth.Credentials    (passwordDigest)
import           Core.Serve.Actions

import qualified Data.Set                 as Set
import           Data.Text                (Text)

import qualified Db.Advanced.Employee     as D
import qualified Db.Types.Employees       as E
import qualified Db.Types.Roles           as R
import qualified Db.Types.UserAccounts    as U

import qualified Logic                    as L

import qualified Protocol                 as P
import qualified Protocol.Employee        as P
import qualified Protocol.Session         as P

import           Servant.API
import           Servant.Server

serveAdmin :: ServerT (NamedRoutes AdminApi) AppAdmin
serveAdmin = AdminApi
  { listEmployees = map L.employee <$> db D.profiles
  , addEmployee = save Nothing
  , getEmployee = \key -> do
      k <- validated (L.entryId key)
      P.deDetails . L.employee <$> db (D.profile k)
  , editEmployee = \raw input -> done $ save (Just raw) input
  , addAccount = \key (P.Credentials login password) -> do
      k <- validated (L.entryId key)
      name <- validated (L.username login)
      (salt, digest) <- passwordDigest password
      P.SavedEntry key <$ db (U.createAccount k $ U.AccountDetails name salt digest)
  , setAccess = \key (P.Access enabled) -> do
      k <- validated (L.entryId key)
      done $ db (U.setAccountEnabled k enabled)
  , replaceRoles = \key (P.Roles roles) -> do
      k <- validated (L.entryId key)
      done $ db (D.replaceRoles k $ Set.map P.wireCode roles)
  , listRoles = L.roleChoices <$> db R.listRoles
  }

save :: Maybe Text -> P.EmployeeInput -> AppAdmin P.SavedEntry
save raw input = do
  key <- validated (traverse L.entryId raw)
  details <- validated (L.employeeDetails input)
  P.SavedEntry . L.handle . E.id <$> db (D.saveEmployee key details $ P.eiActive input)
