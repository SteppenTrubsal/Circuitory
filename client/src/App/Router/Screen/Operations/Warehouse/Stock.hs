{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Stock (stock) where

import           App.Router.Screen.Operations.Warehouse.Movements.Props
import           App.Router.Screen.Operations.Warehouse.Stock.PartStock
import           App.Router.Screen.Operations.Warehouse.Stock.ProductStock
import           App.Type

import           Miso.Types                                                (mountWithProps_)


stock :: Page -> V p m a
stock page
  | stockCategory page == "products" = mountWithProps_ "products" page productStock
  | otherwise                        = mountWithProps_ "parts" page partStock
