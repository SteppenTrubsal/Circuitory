{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations (operations) where

import           App.Router.Screen.Operations.Assembly
import           App.Router.Screen.Operations.Check
import           App.Router.Screen.Operations.Production
import           App.Router.Screen.Operations.Purchasing
import           App.Router.Screen.Operations.Sales
import           App.Router.Screen.Operations.Warehouse
import           App.Type


operations :: Page -> Maybe (V p m a)
operations page = case segments page of
  "orders"      : rest -> Just (sales page rest)
  "purchases"   : rest -> Just (purchasing page rest)
  "production"  : rest -> Just (production page rest)
  "assignments" : rest -> Just (assembly page rest)
  "quality"     : rest -> Just (check page rest)
  ["warehouse"]        -> Just (warehouse page)
  _                    -> Nothing
