{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types.Units.Scheme where

import           Db.Types.Common

import           Squeal.PostgreSQL


type UnitTable = 'Table
  ( '[ "units_pkey"     ::: 'PrimaryKey '["code"]
     , "units_name_key" ::: 'Unique '["name"]
     ] :=>

    '[ "code" ::: Required 'PGtext
     , "name" ::: Required 'PGtext
     ]
  )
