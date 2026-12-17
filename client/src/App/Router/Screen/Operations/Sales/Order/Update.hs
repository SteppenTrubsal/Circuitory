{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.Order.Update where

import           App.Router.Screen.Operations.Sales.Order.Action
import           App.Router.Screen.Operations.Sales.Order.Model
import           App.Router.Screen.Operations.Sales.Order.Props
import           App.Type
import           App.Utility

import           Control.Lens                                    ((.=))

import           Miso.Effect                                     (getProps, io)


updateOrder :: OrderAct -> E OrderProps OrderModel OrderAct
updateOrder Load = do
  number <- orderNumber <$> getProps
  order .= Loading
  io (Received <$> readApi ("/auth/order/" <> str number))

updateOrder (Received reply) = do
  handleAccess reply
  order .= either Failed Loaded reply
