{-# LANGUAGE OverloadedLabels   #-}
{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE TypeApplications   #-}
{-# LANGUAGE DataKinds          #-}
module Db.Types.Employees.Query where
import           Data.Text

import           Db.Interface.Type
import           Db.Types.Common
import           Db.Types.Employees.Type (Employee)
import           Db.Utility

import           Squeal.PostgreSQL


data EmployeeDetails = EmployeeDetails
  { full_name :: Text
  , phone     :: Maybe Text
  , position  :: Text
  , login     :: Text
  , password  :: Text
  }
  deriving stock (Eq, Show)

listEmployees :: DbAct [Employee]
listEmployees = readTable #employees id ()

getEmployee :: Id Employee -> DbAct (Maybe Employee)
getEmployee = findById #employees

createEmployee :: EmployeeDetails -> DbAct Employee
createEmployee details = insertRow #employees
  (Values_ (Default `as` #id
    :* Set (param @1) `as` #full_name
    :* Set (param @2) `as` #phone
    :* Set (param @3) `as` #position
    :* Default `as` #active
    :* Set (param @4) `as` #login
    :* Set (param @5) `as` #password))
  (full_name details, phone details, position details, login details, password details)

updateEmployee :: Id Employee -> EmployeeDetails -> DbAct Employee
updateEmployee key details = updateRow #employees
  (Set (param @2) `as` #full_name
    :* Set (param @3) `as` #phone
    :* Set (param @4) `as` #position
    :* Set (param @5) `as` #login
    :* Set (param @6) `as` #password)
  (#id .== param @1)
  (key, full_name details, phone details, position details, login details, password details)

setEmployeeActive :: Id Employee -> Bool -> DbAct Employee
setEmployeeActive employee active = updateRow #employees
  (Set (param @2) `as` #active) (#id .== param @1) (employee, active)
