module App.Router.Screen.Operations.Warehouse.Acceptance.AcceptProducts.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Warehouse.Acceptance.AcceptProducts.Action
import           App.Router.Screen.Operations.Warehouse.Acceptance.AcceptProducts.Props
import           App.Type

import           Miso.Effect                                                             (getProps)
import           Miso.State                                                              (get)


updateAcceptProducts :: AcceptProductsAct -> E AcceptProductsProps Editor AcceptProductsAct
updateAcceptProducts (AcceptProductsAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id AcceptProductsAct action
