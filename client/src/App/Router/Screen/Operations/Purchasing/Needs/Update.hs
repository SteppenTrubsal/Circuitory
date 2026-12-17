{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Purchasing.Needs.Update where

import           App.Router.Screen.Operations.Purchasing.Needs.Action
import           App.Router.Screen.Operations.Purchasing.Needs.Model
import           App.Type
import           App.Utility

import           Control.Lens                                         ((.=))

import           Miso.Effect                                          (io)


updateNeeds :: NeedsAct -> E () NeedsModel NeedsAct
updateNeeds Load = do
  needs .= Loading
  io (Received <$> readApi "/auth/sales/needs")

updateNeeds (Received reply) = do
  handleAccess reply
  needs .= either Failed Loaded reply
