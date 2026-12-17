{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Purchasing.NewPurchase.Update where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Purchasing.NewPurchase.Action
import           App.Router.Screen.Operations.Purchasing.NewPurchase.Props
import           App.Type

import           Miso.Effect                                                (getProps)
import           Miso.State                                                 (get)
import           Miso.String                                                (fromMisoString)


updateNewPurchase :: NewPurchaseAct -> E NewPurchaseProps Editor NewPurchaseAct
updateNewPurchase (NewPurchaseAct action) = do
  props <- getProps
  state <- get
  edit (formSpec props) state id NewPurchaseAct action

updateNewPurchase (Added key) = do
  props <- getProps
  state <- get
  let select = Set Nothing "supplier" (fromMisoString key)
  edit (formSpec props) state { draft = change select (draft state) } id NewPurchaseAct Reload

updateNewPurchase NothingAdded = pure ()
