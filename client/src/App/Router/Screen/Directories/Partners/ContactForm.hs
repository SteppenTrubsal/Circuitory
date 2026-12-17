module App.Router.Screen.Directories.Partners.ContactForm (contactForm) where

import           App.Router.Screen.Directories.Partners.ContactForm.Action
import           App.Router.Screen.Directories.Partners.ContactForm.Props  (ContactFormProps)
import           App.Router.Screen.Directories.Partners.ContactForm.Update
import           App.Router.Screen.Directories.Partners.ContactForm.View
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types                                                (component)


contactForm :: C ContactFormProps Editor ContactFormAct
contactForm = component emptyEditor updateContactForm viewContactForm
