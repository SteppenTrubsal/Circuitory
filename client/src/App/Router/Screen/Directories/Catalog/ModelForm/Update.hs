module App.Router.Screen.Directories.Catalog.ModelForm.Update where

import           App.Router.Screen.Directories.Catalog.ModelForm.Action
import           App.Router.Screen.Directories.Catalog.ModelForm.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Effect                                            (getProps)
import           Miso.State                                             (get)


updateModelForm :: ModelFormAct -> E ModelFormProps Editor ModelFormAct
updateModelForm (ModelFormAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id ModelFormAct action
