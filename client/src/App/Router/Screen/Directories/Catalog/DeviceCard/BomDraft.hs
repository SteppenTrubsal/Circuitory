module App.Router.Screen.Directories.Catalog.DeviceCard.BomDraft (bomDraft) where

import           App.Router.Screen.Directories.Catalog.DeviceCard.BomDraft.Action
import           App.Router.Screen.Directories.Catalog.DeviceCard.BomDraft.Props  (BomDraftProps)
import           App.Router.Screen.Directories.Catalog.DeviceCard.BomDraft.Update
import           App.Router.Screen.Directories.Catalog.DeviceCard.BomDraft.View
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types                                                       (component)


bomDraft :: C BomDraftProps Editor BomDraftAct
bomDraft = component emptyEditor updateBomDraft viewBomDraft
