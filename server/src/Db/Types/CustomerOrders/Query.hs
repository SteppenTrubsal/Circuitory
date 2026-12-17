{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE OverloadedLabels   #-}
{-# LANGUAGE TypeApplications   #-}
{-# LANGUAGE DataKinds          #-}
module Db.Types.CustomerOrders.Query where

import           Data.Int                     (Int32)
import           Data.Scientific              (Scientific)
import           Data.Text                    (Text)
import           Data.Time                    (Day)

import           Db.Interface.Type
import           Db.Types.Clients.Type        (Client)
import           Db.Types.Common
import           Db.Types.CustomerOrders.Type (CustomerOrder)
import qualified Db.Types.CustomerOrders.Type as CustomerOrder
import           Db.Types.DeviceModels.Type   (DeviceModel)
import           Db.Types.Employees.Type      (Employee)
import           Db.Types.Enums               (OrderStatus)
import           Db.Types.OrderLines.Query    (addOrderLine)
import           Db.Types.OrderLines.Type     (OrderLine)
import           Db.Utility

import           Squeal.PostgreSQL


data OrderDetails = OrderDetails
  { client_id  :: Id Client
  , manager_id :: Id Employee
  , due_on     :: Day
  }
  deriving stock (Eq, Show)

data LineDetails = LineDetails
  { model_id   :: Id DeviceModel
  , quantity   :: Int32
  , unit_price :: Scientific
  }
  deriving stock (Eq, Show)

listOrders :: DbAct [CustomerOrder]
listOrders = readTable #customer_orders id ()

getOrder :: Id CustomerOrder -> DbAct (Maybe CustomerOrder)
getOrder = findById #customer_orders

ordersByStatus :: OrderStatus -> DbAct [CustomerOrder]
ordersByStatus status = readTable #customer_orders
  (where_ (#status .== param @1)) (Only status)

-- Заказ без строк база не примет: заголовок и строки создаются в одной транзакции.
placeOrder :: OrderDetails -> [LineDetails] -> DbAct (CustomerOrder, [OrderLine])
placeOrder details lines' = do
  order <- insertRow #customer_orders
    (Values_ (Default `as` #id
      :* Set (param @1) `as` #client_id
      :* Set (param @2) `as` #manager_id
      :* Default `as` #created_on
      :* Set (param @3) `as` #due_on
      :* Default `as` #status
      :* Set null_ `as` #pause_reason))
    (client_id details, manager_id details, due_on details)
  created <- traverse (addLine order) lines'
  pure (order, created)
  where
    addLine order line = addOrderLine (CustomerOrder.id order)
      (model_id line) (quantity line) (unit_price line)

-- Причина обязательна только для приостановленного заказа.
setOrderStatus :: Id CustomerOrder -> OrderStatus -> Maybe Text -> DbAct CustomerOrder
setOrderStatus order status reason = updateRow #customer_orders
  (Set (param @2) `as` #status
    :* Set (param @3) `as` #pause_reason)
  (#id .== param @1) (order, status, reason)
