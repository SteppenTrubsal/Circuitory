module App.Router.Screen.Directories.Partners.Contacts (contacts) where

import           App.Router.Screen.Directories.Partners.Contacts.Action
import           App.Router.Screen.Directories.Partners.Contacts.Model  (initContactsModel, ContactsModel)
import           App.Router.Screen.Directories.Partners.Contacts.Props
import           App.Router.Screen.Directories.Partners.Contacts.Update
import           App.Router.Screen.Directories.Partners.Contacts.View
import           App.Type

import           Miso.Types                                             (Component (..), component)


contacts :: C ContactsProps ContactsModel ContactsAct
contacts = (component initContactsModel updateContacts viewContacts)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
