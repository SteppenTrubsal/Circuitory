{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE DataKinds        #-}
module Db.Types.OrderLines.Query where

import           Data.Int                     (Int32)
import           Data.Scientific              (Scientific)

import           Db.Interface.Type
import           Db.Types.Common
import           Db.Types.CustomerOrders.Type (CustomerOrder)
import           Db.Types.DeviceModels.Type   (DeviceModel)
import           Db.Types.OrderLines.Type     (OrderLine)
import           Db.Utility

import           Squeal.PostgreSQL


orderLines :: Id CustomerOrder -> DbAct [OrderLine]
orderLines order = readTable #order_lines
  (where_ (#order_id .== param @1)) (Only order)

getOrderLine :: Id OrderLine -> DbAct (Maybe OrderLine)
getOrderLine = findById #order_lines

addOrderLine :: Id CustomerOrder -> Id DeviceModel -> Int32 -> Scientific -> DbAct OrderLine
addOrderLine order model quantity price = insertRow #order_lines
  (Values_ (Default `as` #id
    :* Set (param @1) `as` #order_id
    :* Set (param @2) `as` #model_id
    :* Set (param @3) `as` #quantity
    :* Set (param @4) `as` #unit_price))
  (order, model, quantity, price)
