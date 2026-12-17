{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Materials.Update where

import           App.Router.Screen.Operations.Warehouse.Materials.Action
import           App.Router.Screen.Operations.Warehouse.Materials.Model
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                            ((.=), (<%=))

import           Miso.Effect                                             (getProps, io, io_)


updateMaterials :: MaterialsAct -> E Page MaterialsModel MaterialsAct
updateMaterials Init = do
  page <- getProps
  filters .= fromPage page
  updateMaterials Load

updateMaterials Load = do
  materials .= Loading
  io (Received <$> readApi "/auth/warehouse/materials")

updateMaterials (Received reply) = do
  handleAccess reply
  materials .= either Failed Loaded reply

updateMaterials (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
