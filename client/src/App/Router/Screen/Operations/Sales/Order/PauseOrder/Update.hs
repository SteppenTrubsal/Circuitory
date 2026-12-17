module App.Router.Screen.Operations.Sales.Order.PauseOrder.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Sales.Order.PauseOrder.Action
import           App.Router.Screen.Operations.Sales.Order.PauseOrder.Props
import           App.Type

import           Miso.Effect                                                (getProps)
import           Miso.State                                                 (get)


updatePauseOrder :: PauseOrderAct -> E PauseOrderProps Editor PauseOrderAct
updatePauseOrder (PauseOrderAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id PauseOrderAct action
