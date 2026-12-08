{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE DataKinds        #-}
module Db.Types.EmployeesRoles.Query where

import           Db.Interface.Actions
import           Db.Interface.Type
import           Db.Types.Common
import           Db.Types.Employees      (Employee)
import           Db.Types.EmployeesRoles (EmployeeRole)
import           Db.Types.Roles          (Role)
import           Db.Utility

import           Squeal.PostgreSQL


rolesForEmployee :: Id Employee -> DbAct [Role]
rolesForEmployee employee = rows statement (Only employee)
  where
    statement = query $ select (DotStar #r) $ orderBy [Asc (#r ! #id)] $
      where_ (#er ! #employee_id .== param @1) $ from $
      table (#electronics ! #employee_roles `as` #er)
        & innerJoin (table (#electronics ! #roles `as` #r)) (#r ! #id .== #er ! #role_id)

assignRole :: Id Employee -> Id Role -> DbAct EmployeeRole
assignRole employee role = insertRow #employee_roles
  (Values_ (Default `as` #id :* Set (param @1) `as` #employee_id :* Set (param @2) `as` #role_id))
  (employee, role)

revokeRole :: Id Employee -> Id Role -> DbAct Bool
revokeRole employee role = affected (manipulation $ deleteFrom_ (relation #employee_roles)
  (#employee_id .== param @1 .&& #role_id .== param @2)) (employee, role)
