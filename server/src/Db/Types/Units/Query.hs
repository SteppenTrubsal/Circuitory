{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE DataKinds        #-}
module Db.Types.Units.Query where

import           Data.Text            (Text)

import           Db.Interface.Actions
import           Db.Interface.Type
import           Db.Types.Units.Type  (Unit)
import           Db.Utility

import           Squeal.PostgreSQL


listUnits :: DbAct [Unit]
listUnits = rows statement ()
  where
    statement = query $ select Star $ orderBy [Asc #code] $
      from (table (relation #units))

createUnit :: Text -> Text -> DbAct Unit
createUnit code name = insertRecord #units
  (Values_ (Set (param @1) `as` #code :* Set (param @2) `as` #name))
  (code, name)
