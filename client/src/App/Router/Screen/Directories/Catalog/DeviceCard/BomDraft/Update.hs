module App.Router.Screen.Directories.Catalog.DeviceCard.BomDraft.Update where

import           App.Router.Screen.Directories.Catalog.DeviceCard.BomDraft.Action
import           App.Router.Screen.Directories.Catalog.DeviceCard.BomDraft.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Effect                                                      (getProps)
import           Miso.State                                                       (get)


updateBomDraft :: BomDraftAct -> E BomDraftProps Editor BomDraftAct
updateBomDraft (BomDraftAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id BomDraftAct action
