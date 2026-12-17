{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Admin.Staff.EmployeeForm.Props where

import           App.Router.Screen.Editor
import           App.Router.Screen.Shared
import           App.Utility

import           Data.Maybe

import           Protocol
import           Protocol.Employee

type EmplFormProps = Maybe (DirectoryEntry Employee)

formSpec :: EmplFormProps -> Form
formSpec old =
  ( simple
    (maybe "Новый сотрудник" (const "Изменить") old)
    seedValues
      [ Entry "name" "ФИО" "text" True
      , Entry "position" "Должность" "text" True
      , Entry "phone" "Телефон" "tel" False
      ,Toggle "active" "Активен"
      ]
    (formReq old)
  )
  { destination = if isNothing old then afterCreate else refreshPage }
  where
    afterCreate _ response = do
      SavedEntry handle <- decodeBody response
      pure (GoTo ("/employees/" <> encodeParam handle))

    seedValues =
      maybe
        [("active","true")]
        (\(DirectoryEntry _ x) ->
          [ ("name", eFullName x)
          , ("position", ePosition x)
          , ("phone", fromMaybe "" (ePhone x))
          , ("active", flag (eActive x))
          ]
        ) old


formReq :: EmplFormProps -> Values -> Request
formReq old v =
  payload method path $
    EmployeeInput
      (trim v "name")
      (trim v "position")
      (optional v "phone")
      (value v "active" == "true")
  where
    (method,path) = upsert deEntry "/auth/admin/employee" old
