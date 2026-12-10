module Db.Auth(getActiveProfile) where

import           Db.Interface.Type
import           Db.Types.Common
import           Db.Types.Employees
import           Db.Types.EmployeesRoles
import           Db.Types.Roles
import           Db.Types.UserAccounts

getActiveProfile :: Id Employee -> DbAct (Maybe (Employee, [Role]))
getActiveProfile employee = do
  worker  <- getEmployee employee
  account <- getAccount employee
  case (worker, account) of
    (Just w, Just a) | active w && enabled a -> do
      roles <- rolesForEmployee employee
      pure (Just (w, roles))
    _ -> pure Nothing
