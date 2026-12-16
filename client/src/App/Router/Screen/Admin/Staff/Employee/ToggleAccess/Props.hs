{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Admin.Staff.Employee.ToggleAccess.Props where

import           App.Router.Screen.Editor
import           App.Router.Screen.Shared
import           App.Utility

import           Data.Text                (Text)

import           Protocol.Employee


data ToggleAccProps = ToggleAccProps
  { emloyee :: Text
  , enabled :: Bool
  }
  deriving (Eq)

formSpec :: ToggleAccProps -> Form
formSpec (ToggleAccProps key enable ) =
  simple
    "Изменить доступ"
    [ ("enabled", flag enable) ]
    [Toggle "enabled" "Вход разрешён"] $ \v ->
      payload
        "PUT"
        ("/auth/admin/employee/" <> encodeParam key <> "/account")
        (Access (value v "enabled" == "true"))
