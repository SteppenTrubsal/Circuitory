module App.Router.Screen.Directories.Catalog.DeviceCard.Props where

import           Data.Text (Text)


data DeviceCardProps = DeviceCardProps
  { modelCode  :: Text
  , versionKey :: Text
  }
  deriving (Eq)
