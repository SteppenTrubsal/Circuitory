module App.Router.Screen.Directories.Partners.ContactForm.Update where

import           App.Router.Screen.Directories.Partners.ContactForm.Action
import           App.Router.Screen.Directories.Partners.ContactForm.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Effect                                               (getProps)
import           Miso.State                                                (get)


updateContactForm :: ContactFormAct -> E ContactFormProps Editor ContactFormAct
updateContactForm (ContactFormAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id ContactFormAct action
