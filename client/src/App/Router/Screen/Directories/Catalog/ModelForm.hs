module App.Router.Screen.Directories.Catalog.ModelForm (modelForm) where

import           App.Router.Screen.Directories.Catalog.ModelForm.Action
import           App.Router.Screen.Directories.Catalog.ModelForm.Props  (ModelFormProps)
import           App.Router.Screen.Directories.Catalog.ModelForm.Update
import           App.Router.Screen.Directories.Catalog.ModelForm.View
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types                                             (component)


modelForm :: C ModelFormProps Editor ModelFormAct
modelForm = component emptyEditor updateModelForm viewModelForm
