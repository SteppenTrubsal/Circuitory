{-# LANGUAGE DataKinds         #-}
{-# LANGUAGE OverloadedLabels  #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE DeriveGeneric     #-}
{-# LANGUAGE DeriveAnyClass    #-}
module Db.Advanced.Employee where

import           Control.Monad           (forM_, when)

import qualified Data.Set                as Set
import           Data.Text               (Text)

import           Db.Advanced.Common
import           Db.Interface
import           Db.Interface.Actions
import           Db.Types.Common
import qualified Db.Types.Employees      as E
import qualified Db.Types.EmployeesRoles as ER
import qualified Db.Types.Roles          as R
import qualified Db.Types.UserAccounts   as U

import qualified GHC.Generics            as G

import qualified Generics.SOP            as SOP

import           Squeal.PostgreSQL

data Login = Login
  { employee_id :: Id E.Employee
  , username    :: Text
  , enabled     :: Bool
  }
  deriving (G.Generic, SOP.Generic, SOP.HasDatatypeInfo)

data Profile = Profile E.Employee (Maybe (Text, Bool)) [R.Role]

profiles :: DbAct [Profile]
profiles = do
  employees <- E.listEmployees
  accounts <- rows (query $ select_
    (#employee_id `as` #employee_id :* #username `as` #username :* #enabled `as` #enabled)
    $ from (table (relation #user_accounts))) ()
  links <- rows (query $ select Star $ from (table (relation #employee_roles))) ()
  roles <- indexBy R.id <$> R.listRoles
  let byEmployee = indexBy employee_id accounts
      assigned = groupByKey ER.employee_id links
      account key = (\a -> (username a, enabled a)) <$> byEmployee key
      profileOf e = Profile e (account $ E.id e)
        [r | link <- assigned (E.id e), Just r <- [roles (ER.role_id link)]]
  pure (map profileOf employees)

profile :: Id E.Employee -> DbAct Profile
profile key = do
  employee <- require "Сотрудник" (E.getEmployee key)
  account <- U.getAccount key
  Profile employee ((\a -> (U.username a, U.enabled a)) <$> account) <$> ER.rolesForEmployee key

saveEmployee :: Maybe (Id E.Employee) -> E.EmployeeDetails -> Bool -> DbAct E.Employee
saveEmployee key details active = do
  employee <- maybe E.createEmployee E.updateEmployee key details
  if E.active employee == active
    then pure employee
    else E.setEmployeeActive (E.id employee) active

replaceRoles :: Id E.Employee -> Set.Set Text -> DbAct ()
replaceRoles key wanted = do
  _ <- require "Сотрудник" (E.getEmployee key)
  roles <- R.listRoles
  let selected = Set.fromList [R.id r | r <- roles, Set.member (R.code r) wanted]
  when (Set.size selected /= Set.size wanted) $ invalid "Неизвестная роль"
  old <- Set.fromList . map R.id <$> ER.rolesForEmployee key
  forM_ (old Set.\\ selected) (ER.revokeRole key)
  forM_ (selected Set.\\ old) (ER.assignRole key)
