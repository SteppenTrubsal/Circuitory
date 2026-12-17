module App.Router.Screen.Operations.Warehouse.Movements.Update where

import           App.Router.Screen.Operations.Warehouse.Movements.Action
import           App.Router.Screen.Operations.Warehouse.Movements.Model
import           App.Router.Screen.Operations.Warehouse.Movements.Props
import           App.Router.Screen.Table.Utility
import           App.Type
import           App.Utility

import           Control.Lens                                            ((.=), (<%=))

import           Miso.Effect                                             (getProps, io, io_)


updateMovements :: MovementsAct -> E Page MovementsModel MovementsAct
updateMovements Init = do
  page <- getProps
  filters .= fromPage page
  updateMovements Load

updateMovements Load = do
  page <- getProps
  movements .= Loading
  io (Received <$> readApi (historyUrl page))

updateMovements (Received reply) = do
  handleAccess reply
  movements .= either Failed Loaded reply

updateMovements (Filter action) = do
  next <- filters <%= apply action
  io_ (saveFilters next)
