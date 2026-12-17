module App.Router.Screen.Directories.Partners.Contacts.Update where

import           App.Router.Screen.Directories.Partners.Contacts.Action
import           App.Router.Screen.Directories.Partners.Contacts.Model
import           App.Router.Screen.Directories.Partners.Contacts.Props
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                           ((.=), (<%=))

import           Miso.Effect                                            (getProps, io, io_)


updateContacts :: ContactsAct -> E ContactsProps ContactsModel ContactsAct
updateContacts Init = do
  page <- currentPage <$> getProps
  filters .= fromPage page
  updateContacts Load

updateContacts Load = do
  url <- directoryUrl <$> getProps
  contacts .= Loading
  io (Received <$> readApi url)

updateContacts (Received reply) = do
  handleAccess reply
  contacts .= either Failed Loaded reply

updateContacts (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
