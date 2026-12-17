module App.Router.Screen.Directories.Catalog.ModelForm.View where

import           App.Router.Screen.Directories.Catalog.ModelForm.Action
import           App.Router.Screen.Directories.Catalog.ModelForm.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types                                             (vprops)


viewModelForm :: Editor -> V ModelFormProps Editor ModelFormAct
viewModelForm editor = vprops $ \props ->
  renderEditor (formSpec props) editor ModelFormAct
