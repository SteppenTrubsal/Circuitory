module App.Router.Screen.Directories.Catalog.DeviceCard.ReleaseBom.View where

import           App.Router.Screen.Directories.Catalog.DeviceCard.ReleaseBom.Action
import           App.Router.Screen.Directories.Catalog.DeviceCard.ReleaseBom.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types                                                         (vprops)


viewReleaseBom :: Editor -> V ReleaseBomProps Editor ReleaseBomAct
viewReleaseBom editor = vprops $ \props ->
  renderEditor (formSpec props) editor ReleaseBomAct
