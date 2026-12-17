module App.Router.Screen.Directories.Partners.ContactForm.View where

import           App.Router.Screen.Directories.Partners.ContactForm.Action
import           App.Router.Screen.Directories.Partners.ContactForm.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types                                                (vprops)


viewContactForm :: Editor -> V ContactFormProps Editor ContactFormAct
viewContactForm editor = vprops $ \props ->
  renderEditor (formSpec props) editor ContactFormAct
