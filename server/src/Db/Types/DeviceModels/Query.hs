{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE OverloadedLabels   #-}
{-# LANGUAGE TypeApplications   #-}
{-# LANGUAGE DataKinds          #-}
module Db.Types.DeviceModels.Query where

import           Data.Text                  (Text)

import           Db.Interface.Type
import           Db.Types.Common
import           Db.Types.DeviceModels.Type (DeviceModel)
import           Db.Utility

import           Squeal.PostgreSQL


data ModelDetails = ModelDetails
  { code        :: Text
  , name        :: Text
  , description :: Maybe Text
  }
  deriving stock (Eq, Show)

listModels :: DbAct [DeviceModel]
listModels = readTable #device_models id ()

getModel :: Id DeviceModel -> DbAct (Maybe DeviceModel)
getModel = findById #device_models

createModel :: ModelDetails -> DbAct DeviceModel
createModel details = insertRow #device_models
  (Values_ (Default `as` #id
    :* Set (param @1) `as` #code
    :* Set (param @2) `as` #name
    :* Set (param @3) `as` #description))
  (code details, name details, description details)

updateModel :: Id DeviceModel -> ModelDetails -> DbAct DeviceModel
updateModel key details = updateRow #device_models
  (Set (param @2) `as` #code
    :* Set (param @3) `as` #name
    :* Set (param @4) `as` #description)
  (#id .== param @1) (key, code details, name details, description details)
