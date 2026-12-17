{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.NewOrder.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Sales.NewOrder.Action
import           App.Router.Screen.Operations.Sales.NewOrder.Props
import           App.Type

import           Miso.Effect                                        (getProps)
import           Miso.State                                         (get)
import           Miso.String                                        (fromMisoString)


updateNewOrder :: NewOrderAct -> E NewOrderProps Editor NewOrderAct
updateNewOrder (NewOrderAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id NewOrderAct action

updateNewOrder (Added key) = do
  props <- getProps
  state <- get
  let select = Set Nothing "client" (fromMisoString key)
  edit (formSpec props) state { draft = change select (draft state) } id NewOrderAct Reload

updateNewOrder NothingAdded = pure ()
