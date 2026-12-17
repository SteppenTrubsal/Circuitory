module App.Router.Screen.Directories.Catalog.PartForm.Update where

import           App.Router.Screen.Directories.Catalog.PartForm.Action
import           App.Router.Screen.Directories.Catalog.PartForm.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Effect                                           (getProps)
import           Miso.State                                            (get)


updatePartForm :: PartFormAct -> E PartFormProps Editor PartFormAct
updatePartForm (PartFormAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id PartFormAct action
