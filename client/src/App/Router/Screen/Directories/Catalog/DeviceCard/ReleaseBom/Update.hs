module App.Router.Screen.Directories.Catalog.DeviceCard.ReleaseBom.Update where

import           App.Router.Screen.Directories.Catalog.DeviceCard.ReleaseBom.Action
import           App.Router.Screen.Directories.Catalog.DeviceCard.ReleaseBom.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Effect                                                        (getProps)
import           Miso.State                                                         (get)


updateReleaseBom :: ReleaseBomAct -> E ReleaseBomProps Editor ReleaseBomAct
updateReleaseBom (ReleaseBomAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id ReleaseBomAct action
