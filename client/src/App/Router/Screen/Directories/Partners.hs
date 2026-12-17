{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Directories.Partners (clients, suppliers) where

import           App.Router.Screen.Directories.Partners.ContactForm
import           App.Router.Screen.Directories.Partners.ContactForm.Props
import           App.Router.Screen.Directories.Partners.Contacts
import           App.Router.Screen.Directories.Partners.Contacts.Props
import           App.Type
import           App.Utility

import           Data.Text                                                (Text)

import           Miso.Types                                               (mountWithProps_, vfrag)


clients, suppliers :: Page -> V p m a
clients   = directory "Клиенты" "/auth/sales/client"
suppliers = directory "Поставщики" "/auth/sales/supplier"

directory :: Text -> Text -> Page -> V p m a
directory caption url page = vfrag
  [ title caption
      [ mountWithProps_ "new" (ContactFormProps url Nothing) contactForm ]
  , mountWithProps_ "contacts" (ContactsProps page url) contacts
  ]
