module App.Router.Screen.Operations.Warehouse.Movements (movements) where

import           App.Router.Screen.Operations.Warehouse.Movements.Action
import           App.Router.Screen.Operations.Warehouse.Movements.Model  (MovementsModel, initMovementsModel)
import           App.Router.Screen.Operations.Warehouse.Movements.Update (updateMovements)
import           App.Router.Screen.Operations.Warehouse.Movements.View   (viewMovements)
import           App.Type

import           Miso.Types                                              (Component (..), component)


movements :: C Page MovementsModel MovementsAct
movements = (component initMovementsModel updateMovements viewMovements)
  { mount = Just Init
  , onPropsChanged = Just (\_ _ -> Init)
  }
