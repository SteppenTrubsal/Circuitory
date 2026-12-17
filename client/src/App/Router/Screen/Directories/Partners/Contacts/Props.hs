module App.Router.Screen.Directories.Partners.Contacts.Props where

import           App.Type

import           Data.Text (Text)


data ContactsProps = ContactsProps
  { currentPage  :: Page
  , directoryUrl :: Text
  }
  deriving (Eq)
