module App.Router.Screen.Operations.Sales.Order.PauseOrder (pauseOrder) where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Sales.Order.PauseOrder.Action
import           App.Router.Screen.Operations.Sales.Order.PauseOrder.Props  (PauseOrderProps)
import           App.Router.Screen.Operations.Sales.Order.PauseOrder.Update (updatePauseOrder)
import           App.Router.Screen.Operations.Sales.Order.PauseOrder.View   (viewPauseOrder)
import           App.Type

import           Miso.Types                                                 (component)


pauseOrder :: C PauseOrderProps Editor PauseOrderAct
pauseOrder = component emptyEditor updatePauseOrder viewPauseOrder
