{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Directories.Partners.Contacts.View where

import           App.Router.Screen.Directories.Partners.ContactForm
import           App.Router.Screen.Directories.Partners.ContactForm.Props
import           App.Router.Screen.Directories.Partners.Contacts.Action
import           App.Router.Screen.Directories.Partners.Contacts.Model
import           App.Router.Screen.Directories.Partners.Contacts.Props
import           App.Router.Screen.Table                                  (listing)
import           App.Type
import           App.Utility

import           Control.Lens                                             ((^.))

import           Data.Maybe                                               (fromMaybe)
import           Data.Text                                                (Text)
import qualified Data.Text                                                as T

import           Miso.Types                                               (mountWithProps_, ms, vprops)

import           Protocol


viewContacts :: ContactsModel -> V ContactsProps ContactsModel ContactsAct
viewContacts model = vprops $ \(ContactsProps page url) ->
  remote Load (model ^. contacts) $ \rows ->
    listing
      (model ^. filters)
      Filter
      Load
      "Справочник пока пуст"
      []
      False
      ["Название", "Телефон", "Почта", ""]
      (map (contactRow url) (selectedContacts page rows))

selectedContacts :: Page -> [DirectoryEntry ContactDetails] -> [DirectoryEntry ContactDetails]
selectedContacts page
  | T.null key = id
  | otherwise  = filter ((== key) . deEntry)
  where
    key = decodeSearch (param page "contact")

contactRow :: Text -> DirectoryEntry ContactDetails -> (Text, Text, Bool, [V p m a])
contactRow url entry@(DirectoryEntry key contact) =
  ( searchText
  , ""
  , False
  , [ txt (cdName contact)
    , txt (cdPhone contact)
    , txt (fromMaybe "—" (cdEmail contact))
    , mountWithProps_ (ms ("edit" <> encodeParam key)) props contactForm
    ]
  )
  where
    props = ContactFormProps url (Just entry)
    searchText = T.unwords
      [ cdName contact
      , cdPhone contact
      , fromMaybe "" (cdEmail contact)
      ]
