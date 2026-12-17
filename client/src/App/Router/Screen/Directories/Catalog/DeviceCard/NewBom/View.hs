module App.Router.Screen.Directories.Catalog.DeviceCard.NewBom.View where

import           App.Router.Screen.Directories.Catalog.DeviceCard.NewBom.Action
import           App.Router.Screen.Directories.Catalog.DeviceCard.NewBom.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Types                                                     (vprops)


viewNewBom :: Editor -> V NewBomProps Editor NewBomAct
viewNewBom editor = vprops $ \props ->
  renderEditor (formSpec props) editor NewBomAct
