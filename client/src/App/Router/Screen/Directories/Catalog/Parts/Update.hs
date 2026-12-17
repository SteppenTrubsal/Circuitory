module App.Router.Screen.Directories.Catalog.Parts.Update where

import           App.Router.Screen.Directories.Catalog.Parts.Action
import           App.Router.Screen.Directories.Catalog.Parts.Model
import           App.Router.Screen.Directories.Catalog.Route
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                       ((.=), (<%=))

import           Miso.Effect                                        (getProps, io, io_)


updateParts :: PartsAct -> E Page PartsModel PartsAct
updateParts Init = do
  page <- getProps
  filters .= fromPage page
  updateParts Load

updateParts Load = do
  parts .= Loading
  io (Received <$> readApi partsUrl)

updateParts (Received reply) = do
  handleAccess reply
  parts .= either Failed Loaded reply

updateParts (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
