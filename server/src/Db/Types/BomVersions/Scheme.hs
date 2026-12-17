{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.BomVersions.Scheme where

import           Db.Types.Common

import           Squeal.PostgreSQL


type BomVersionTable = 'Table
  ( '[ "bom_versions_pkey"                    ::: 'PrimaryKey '["id"]
     , "bom_versions_model_id_fkey"           ::: Ref "model_id" "device_models"
     , "bom_versions_model_id_version_no_key" ::: 'Unique '["model_id", "version_no"]
     , "bom_versions_id_model_id_key"         ::: 'Unique '["id", "model_id"]
     ] :=>

    '[ "id"         ::: Defaulted 'PGint8
     , "model_id"   ::: Required 'PGint8
     , "version_no" ::: Required 'PGint4
     , "released"   ::: Defaulted 'PGbool
     ]
  )
