module App.Router.Screen.Directories.Catalog.DeviceCard (deviceCard) where

import           App.Router.Screen.Directories.Catalog.DeviceCard.Action
import           App.Router.Screen.Directories.Catalog.DeviceCard.Model
import           App.Router.Screen.Directories.Catalog.DeviceCard.Props
import           App.Router.Screen.Directories.Catalog.DeviceCard.Update
import           App.Router.Screen.Directories.Catalog.DeviceCard.View
import           App.Type

import           Miso.Types                                              (Component (..), component)


deviceCard :: C DeviceCardProps DeviceCardModel DeviceCardAct
deviceCard = (component initDeviceCardModel updateDeviceCard viewDeviceCard)
  { mount = Just Load
  , onPropsChanged = Just (\_ _ -> Load)
  }
