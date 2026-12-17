{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Admin.Staff where

import           App.Router.Screen.Admin.Staff.Employee
import           App.Router.Screen.Admin.Staff.EmployeeForm
import           App.Router.Screen.Admin.Staff.Employees
import           App.Router.Utility
import           App.Type
import           App.Utility

import           Data.Text                                  (Text)

import           Miso.Types

staff :: Page -> [Text] -> V p m a
staff page [] =
  vfrag
    [ title "Сотрудники"
        [ mountWithProps_ "new" Nothing employeeForm ]
    , mountWithProps_ "employees" page employees
    ]

staff _ [raw] =
  back "/employees" "Сотрудники"
    [ mountWithProps_ "employee" (decodeSegment raw) employee ]

staff _ _ = notFound
