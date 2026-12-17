module App.Router.Screen.Directories.Catalog.DeviceCard.Update where

import           App.Router.Screen.Directories.Catalog.DeviceCard.Action
import           App.Router.Screen.Directories.Catalog.DeviceCard.Model
import           App.Router.Screen.Directories.Catalog.DeviceCard.Props
import           App.Router.Screen.Directories.Catalog.Route
import           App.Type
import           App.Utility

import           Control.Lens                                            ((.=))

import           Miso.Effect                                             (getProps, io)


updateDeviceCard :: DeviceCardAct -> E DeviceCardProps DeviceCardModel DeviceCardAct
updateDeviceCard Load = do
  code <- modelCode <$> getProps
  deviceDetails .= Loading
  io (Received <$> readApi (modelUrl code))

updateDeviceCard (Received reply) = do
  handleAccess reply
  deviceDetails .= either Failed Loaded reply
