module Db.Types.DeviceModels
  ( DeviceModel (..)
  , DeviceModelTable
  , ModelDetails (ModelDetails)
  , listModels
  , getModel
  , createModel
  , updateModel
  ) where

import           Db.Types.DeviceModels.Query
import           Db.Types.DeviceModels.Scheme
import           Db.Types.DeviceModels.Type
