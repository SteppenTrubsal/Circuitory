module App.Router.Screen.Directories.Catalog.Models.Update where

import           App.Router.Screen.Directories.Catalog.Models.Action
import           App.Router.Screen.Directories.Catalog.Models.Model
import           App.Router.Screen.Directories.Catalog.Route
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                        ((.=), (<%=))

import           Miso.Effect                                         (getProps, io, io_)


updateModels :: ModelsAct -> E Page ModelsModel ModelsAct
updateModels Init = do
  page <- getProps
  filters .= fromPage page
  updateModels Load

updateModels Load = do
  models .= Loading
  io (Received <$> readApi modelsUrl)

updateModels (Received reply) = do
  handleAccess reply
  models .= either Failed Loaded reply

updateModels (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
