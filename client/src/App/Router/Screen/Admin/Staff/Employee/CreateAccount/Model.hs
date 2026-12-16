{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Admin.Staff.Employee.CreateAccount.Model where

import           App.Router.Screen.Editor
import           App.Utility

import           Data.Text                (Text)

import           Protocol.Session


formSpec :: Text -> Form
formSpec key =
  simple "Создать учётную запись" []
    [ Entry "login" "Логин" "login" True
    , Entry "password" "Начальный пароль" "password" True] $ \v ->
      post
        ("/auth/admin/employee/" <> encodeParam key <> "/account")
        (Credentials (value v "login") (value v "password"))
