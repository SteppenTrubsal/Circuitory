{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Directories.Partners.Contacts.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol


data ContactsModel = ContactsModel
  { _filters  :: Filters
  , _contacts :: Remote [DirectoryEntry ContactDetails]
  }
  deriving (Eq)
makeLenses ''ContactsModel

initContactsModel :: ContactsModel
initContactsModel = ContactsModel initial Loading
