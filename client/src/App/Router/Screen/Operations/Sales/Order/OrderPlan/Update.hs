{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.Order.OrderPlan.Update where

import           App.Router.Screen.Operations.Sales.Order.OrderPlan.Action
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.Model
import           App.Router.Screen.Operations.Sales.Order.Props
import           App.Type
import           App.Utility

import           Control.Lens                                              ((.=))

import           Miso.Effect                                               (getProps, io)


updateOrderPlan :: OrderPlanAct -> E OrderSectionProps OrderPlanModel OrderPlanAct
updateOrderPlan Load = do
  number <- sectionNumber <$> getProps
  positions .= Loading
  io (Received <$> readApi ("/auth/leader/order/" <> str number))

updateOrderPlan (Received reply) = do
  handleAccess reply
  positions .= either Failed Loaded reply
