module App.Router.Screen.Directories.Catalog.DeviceCard.ReleaseBom (releaseBom) where

import           App.Router.Screen.Directories.Catalog.DeviceCard.ReleaseBom.Action
import           App.Router.Screen.Directories.Catalog.DeviceCard.ReleaseBom.Props  (ReleaseBomProps)
import           App.Router.Screen.Directories.Catalog.DeviceCard.ReleaseBom.Update
import           App.Router.Screen.Directories.Catalog.DeviceCard.ReleaseBom.View
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types                                                         (component)


releaseBom :: C ReleaseBomProps Editor ReleaseBomAct
releaseBom = component emptyEditor updateReleaseBom viewReleaseBom
