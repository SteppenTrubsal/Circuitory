{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Norms.View where

import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Norms.Action
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Norms.Model
import           App.Type
import           App.Utility

import           Control.Lens                                                              ((^.))

import           Protocol.Production                                                       (SupplyNorm (..))


viewNorms :: NormsModel -> V BomAddress NormsModel NormsAct
viewNorms model = remote Load (model ^. norms) $ \rows ->
  table ["Компонент", "Норма", "На складе", "Единица"] (map normRow rows)

normRow :: SupplyNorm -> [V p m a]
normRow item =
  [ txt (snSku item <> " · " <> snName item)
  , txt (decimal (snNorm item))
  , txt (decimal (snOnHand item))
  , txt (snUnit item)
  ]
