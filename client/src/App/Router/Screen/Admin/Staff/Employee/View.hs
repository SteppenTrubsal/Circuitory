{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Admin.Staff.Employee.View(viewEmpl) where

import           App.Router.Screen.Admin.Staff.Employee.Action
import           App.Router.Screen.Admin.Staff.Employee.CreateAccount
import           App.Router.Screen.Admin.Staff.Employee.EmployeeRoles
import           App.Router.Screen.Admin.Staff.Employee.EmployeeRoles.Props hiding (roles)
import           App.Router.Screen.Admin.Staff.Employee.Model
import           App.Router.Screen.Admin.Staff.Employee.ToggleAccess
import           App.Router.Screen.Admin.Staff.Employee.ToggleAccess.Props
import           App.Router.Screen.Admin.Staff.EmployeeForm
import           App.Router.Screen.Shared
import           App.Type
import           App.Utility

import           Control.Lens

import           Data.Maybe
import           Data.Text                                                  (Text)

import           Miso.Html.Element
import           Miso.Types

import           Protocol
import           Protocol.Employee


viewEmpl :: EmplModel -> V Text EmplModel EmplAct
viewEmpl mode =
  remote Load (mode ^. employee) renderEmpl

renderEmpl :: Employee -> V Text EmplModel EmplAct
renderEmpl person =
  vfrag
    [ titl person
    , detail person
    , acc person
    , rols person
    ]

titl :: Employee -> V Text EmplModel EmplAct
titl pers = vprops $ \key ->
  title (eFullName pers)
    [mountWithProps_ "edit"
      (Just (DirectoryEntry key pers))
      employeeForm
    ]

detail :: Employee -> V Text EmplModel EmplAct
detail pers =
  panel "Сотрудник"
    [ facts
      [ ("Должность", ePosition pers)
      , ("Телефон", fromMaybe "-" (ePhone pers))
      , ("Активен", yesNo (eActive pers))
      ]
    ]

acc :: Employee -> V Text EmplModel EmplAct
acc x = vprops $ \key ->
  panel "Учётная запись"
    [ case eAccount x of
        Nothing -> mountWithProps_ "new" key createAccount
        Just a -> vfrag
          [ facts
            [ ("Логин", aUsername a)
            , ("Вход разрешён", yesNo (aEnabled a))
            ]
          , mountWithProps_ "access"
              (ToggleAccProps key (aEnabled a))
              toggleAccess
          ]
    ]

rols :: Employee -> V Text EmplModel EmplAct
rols x = vprops $ \key ->
  panel "Роли"
    [ if null (eRoleCodes x)
        then hint "Роли не назначены"
        else ul_ []
          [ li_ [] [txt name]
          | (code,name) <- roles
          , code `elem` eRoleCodes x
          ]
      , mountWithProps_ "roles"
        (EmplRolesProps key (eRoleCodes x))
        employeeRoles
      ]
