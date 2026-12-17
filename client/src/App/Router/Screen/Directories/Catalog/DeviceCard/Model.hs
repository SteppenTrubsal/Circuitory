{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Directories.Catalog.DeviceCard.Model where

import           App.Type

import           Control.Lens     (makeLenses)

import           Protocol.Catalog (DeviceDetail)


newtype DeviceCardModel = DeviceCardModel
  { _deviceDetails :: Remote DeviceDetail
  }
  deriving (Eq)
makeLenses ''DeviceCardModel

initDeviceCardModel :: DeviceCardModel
initDeviceCardModel = DeviceCardModel Loading
