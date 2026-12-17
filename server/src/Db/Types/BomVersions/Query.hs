{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE DataKinds        #-}
module Db.Types.BomVersions.Query where

import           Data.Int                   (Int32)

import           Db.Interface.Type
import           Db.Types.BomVersions.Type  (BomVersion)
import           Db.Types.Common
import           Db.Types.DeviceModels.Type (DeviceModel)
import           Db.Utility

import           Squeal.PostgreSQL


modelVersions :: Id DeviceModel -> DbAct [BomVersion]
modelVersions model = readTable #bom_versions
  (where_ (#model_id .== param @1)) (Only model)

getBomVersion :: Id BomVersion -> DbAct (Maybe BomVersion)
getBomVersion = findById #bom_versions

createBomVersion :: Id DeviceModel -> Int32 -> DbAct BomVersion
createBomVersion model number = insertRow #bom_versions
  (Values_ (Default `as` #id
    :* Set (param @1) `as` #model_id
    :* Set (param @2) `as` #version_no
    :* Default `as` #released))
  (model, number)

-- Утверждённая версия неизменяема; пустую версию база не утвердит.
releaseBomVersion :: Id BomVersion -> DbAct BomVersion
releaseBomVersion version = updateRow #bom_versions
  (Set true `as` #released) (#id .== param @1) (Only version)
