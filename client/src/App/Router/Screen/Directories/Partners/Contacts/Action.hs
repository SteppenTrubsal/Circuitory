module App.Router.Screen.Directories.Partners.Contacts.Action where

import           App.Router.Screen.Table.Type
import           App.Type

import           Protocol


data ContactsAct
  = Init
  | Load
  | Received (Result [DirectoryEntry ContactDetails])
  | Filter FilterAction
