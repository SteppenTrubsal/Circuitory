{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE DataKinds        #-}
module Db.Types.BomItems.Query where

import           Data.Scientific           (Scientific)

import           Db.Interface.Actions
import           Db.Interface.Type
import           Db.Types.BomItems.Type    (BomItem)
import           Db.Types.BomVersions.Type (BomVersion)
import           Db.Types.Common
import           Db.Types.Components.Type  (Component)
import           Db.Utility

import           Squeal.PostgreSQL


bomItems :: Id BomVersion -> DbAct [BomItem]
bomItems bom = rows statement (Only bom)
  where
    statement = query $ select Star $ orderBy [Asc #component_id] $
      where_ (#bom_id .== param @1) $ from (table (relation #bom_items))

addBomItem :: Id BomVersion -> Id Component -> Scientific -> DbAct BomItem
addBomItem bom component quantity = insertRecord #bom_items
  (Values_ (Set (param @1) `as` #bom_id
    :* Set (param @2) `as` #component_id
    :* Set (param @3) `as` #quantity))
  (bom, component, quantity)

removeBomItem :: Id BomVersion -> Id Component -> DbAct Bool
removeBomItem bom component = affected (manipulation $ deleteFrom_ (relation #bom_items)
  (#bom_id .== param @1 .&& #component_id .== param @2)) (bom, component)
