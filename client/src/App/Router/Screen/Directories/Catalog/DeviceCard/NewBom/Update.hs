module App.Router.Screen.Directories.Catalog.DeviceCard.NewBom.Update where

import           App.Router.Screen.Directories.Catalog.DeviceCard.NewBom.Action
import           App.Router.Screen.Directories.Catalog.DeviceCard.NewBom.Props
import           App.Router.Screen.Editor
import           App.Type

import           Miso.Effect                                                    (getProps)
import           Miso.State                                                     (get)


updateNewBom :: NewBomAct -> E NewBomProps Editor NewBomAct
updateNewBom (NewBomAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id NewBomAct action
