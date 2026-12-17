module App.Router.Screen.Directories.Catalog.DeviceCard.NewBom (newBom) where

import           App.Router.Screen.Directories.Catalog.DeviceCard.NewBom.Action
import           App.Router.Screen.Directories.Catalog.DeviceCard.NewBom.Props  (NewBomProps)
import           App.Router.Screen.Directories.Catalog.DeviceCard.NewBom.Update
import           App.Router.Screen.Directories.Catalog.DeviceCard.NewBom.View
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types                                                     (component)


newBom :: C NewBomProps Editor NewBomAct
newBom = component emptyEditor updateNewBom viewNewBom
