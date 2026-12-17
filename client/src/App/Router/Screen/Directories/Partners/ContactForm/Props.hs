module App.Router.Screen.Directories.Partners.ContactForm.Props where

import           App.Router.Screen.Editor         (Form)
import           App.Router.Screen.Shared.Contact (contactSpec)

import           Data.Text                        (Text)

import           Protocol


data ContactFormProps = ContactFormProps
  { contactUrl      :: Text
  , existingContact :: Maybe (DirectoryEntry ContactDetails)
  }
  deriving (Eq)

formSpec :: ContactFormProps -> Form
formSpec (ContactFormProps url old) = contactSpec url old
