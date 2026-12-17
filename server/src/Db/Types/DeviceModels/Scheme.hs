{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.DeviceModels.Scheme where

import           Db.Types.Common

import           Squeal.PostgreSQL


type DeviceModelTable = 'Table
  ( '[ "device_models_pkey"     ::: 'PrimaryKey '["id"]
     , "device_models_code_key" ::: 'Unique '["code"]
     ] :=>

    '[ "id"          ::: Defaulted 'PGint8
     , "code"        ::: Required 'PGtext
     , "name"        ::: Required 'PGtext
     , "description" ::: Nullable 'PGtext
     ]
  )
