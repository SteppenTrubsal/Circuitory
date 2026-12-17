module App.Router.Screen.Directories.Catalog.DeviceCard.BomDraft.View where

import           App.Router.Screen.Directories.Catalog.DeviceCard.BomDraft.Action
import           App.Router.Screen.Directories.Catalog.DeviceCard.BomDraft.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types                                                       (vprops)


viewBomDraft :: Editor -> V BomDraftProps Editor BomDraftAct
viewBomDraft editor = vprops $ \props ->
  renderEditor (formSpec props) editor BomDraftAct
