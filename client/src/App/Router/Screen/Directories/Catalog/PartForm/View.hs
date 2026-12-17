module App.Router.Screen.Directories.Catalog.PartForm.View where

import           App.Router.Screen.Directories.Catalog.PartForm.Action
import           App.Router.Screen.Directories.Catalog.PartForm.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types                                            (vprops)


viewPartForm :: Editor -> V PartFormProps Editor PartFormAct
viewPartForm editor = vprops $ \props ->
  renderEditor (formSpec props) editor PartFormAct
