{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Shared.QuickContact.Props where

import           App.Router.Screen.Editor
import           App.Router.Screen.Shared.Contact (contactSpec)

import           Data.Text                        (Text)


data QuickContactProps = Client | Supplier
  deriving (Eq)

directoryUrl :: QuickContactProps -> Text
directoryUrl Client   = "/auth/sales/client"
directoryUrl Supplier = "/auth/sales/supplier"

formSpec :: QuickContactProps -> Form
formSpec role = (contactSpec (directoryUrl role) Nothing) { caption = label role }
  where
    label Client   = "Добавить клиента"
    label Supplier = "Добавить поставщика"
