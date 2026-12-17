{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE OverloadedLabels   #-}
{-# LANGUAGE TypeApplications   #-}
{-# LANGUAGE DataKinds          #-}
module Db.Types.Components.Query where

import           Data.Text                (Text)

import           Db.Interface.Type
import           Db.Types.Common
import           Db.Types.Components.Type (Component)
import           Db.Utility

import           Squeal.PostgreSQL


data ComponentDetails = ComponentDetails
  { sku       :: Text
  , name      :: Text
  , unit_code :: Text
  }
  deriving stock (Eq, Show)

listComponents :: DbAct [Component]
listComponents = readTable #components id ()

getComponent :: Id Component -> DbAct (Maybe Component)
getComponent = findById #components

createComponent :: ComponentDetails -> DbAct Component
createComponent details = insertRow #components
  (Values_ (Default `as` #id
    :* Set (param @1) `as` #sku
    :* Set (param @2) `as` #name
    :* Set (param @3) `as` #unit_code))
  (sku details, name details, unit_code details)

updateComponent :: Id Component -> ComponentDetails -> DbAct Component
updateComponent key details = updateRow #components
  (Set (param @2) `as` #sku
    :* Set (param @3) `as` #name
    :* Set (param @4) `as` #unit_code)
  (#id .== param @1) (key, sku details, name details, unit_code details)
