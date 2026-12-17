{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Admin.Staff.Employees.View where

import           App.Router.Screen.Admin.Staff.Employees.Action
import           App.Router.Screen.Admin.Staff.Employees.Model
import           App.Router.Screen.Shared.Doc                   (yesNo)
import           App.Router.Screen.Table                        (listing)
import           App.Type
import           App.Utility

import           Control.Lens                                   ((^.))

import           Data.Maybe                                     (fromMaybe)
import           Data.Text                                      (Text)
import qualified Data.Text                                      as T

import           Protocol
import           Protocol.Employee


viewEmpls :: EmplsModel -> V Page EmplsModel EmplsAct
viewEmpls model = remote Load (model ^. employees) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "Сотрудников пока нет"
    [ ("", "Все")
    , ("active", "Активные")
    , ("inactive", "Неактивные")
    ]
    False
    [ "Сотрудник"
    , "Должность"
    , "Телефон"
    , "Логин"
    , "Активен"
    , "Вход"
    , "Роли"
    ]
    (map employeeRow rows)


employeeRow :: DirectoryEntry Employee -> (Text, Text, Bool, [V p m a])
employeeRow (DirectoryEntry key person) =
  ( searchText
  , if eActive person then "active" else "inactive"
  , False
  , [ link ("/employees/" <> encodeParam key) (eFullName person)
    , txt (ePosition person)
    , txt (fromMaybe "-" (ePhone person))
    , txt (maybe "-" aUsername account)
    , txt (yesNo (eActive person))
    , txt (maybe "Нет записи" (yesNo . aEnabled) account)
    , txt (T.intercalate ", " assigned)
    ]
  )
  where
    account = eAccount person

    searchText = T.unwords
      [ eFullName person
      , ePosition person
      , maybe "" aUsername account
      ]

    assigned =
      [ name
      | (code, name) <- roles
      , code `elem` eRoleCodes person
      ]
