module App.Router.Screen.Directories.Catalog.DeviceCard.Action where

import           App.Type

import           Protocol.Catalog (DeviceDetail)


data DeviceCardAct
  = Load
  | Received (Result DeviceDetail)
