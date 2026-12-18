{-# LANGUAGE DataKinds #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TypeApplications #-}
module Db.Advanced.Sales where

import           Control.Monad (void, when)
import           Data.List.NonEmpty (NonEmpty)
import           Data.Text (Text)

import           Db.Advanced.Common
import           Db.Interface
import           Db.Interface.Actions
import qualified Db.Types.Clients as C
import           Db.Types.Common
import qualified Db.Types.CustomerOrders as O
import qualified Db.Types.DeviceModels as M
import qualified Db.Types.Employees as E
import           Db.Types.Enums
import qualified Db.Types.OrderLines as L
import qualified Db.Types.ProductionJobs as J
import qualified Db.Types.Views as V
import           Db.Utility
import           Squeal.PostgreSQL

data Position = Position
  { line :: L.OrderLine
  , model :: M.DeviceModel
  , stock :: V.OrderLineStock
  , jobs :: [J.ProductionJob]
  }

data Sale = Sale
  { header :: O.CustomerOrder
  , client :: C.Client
  , manager :: E.Employee
  , positions :: NonEmpty Position
  }

orderLines :: DbAct [L.OrderLine]
orderLines = readTable #order_lines id ()

sales :: DbAct [Sale]
sales = do
  orders <- O.listOrders
  clients <- indexBy C.id <$> C.listClients
  staff <- indexBy E.id <$> E.listEmployees
  items <- groupByKey L.order_id <$> orderLines
  models <- indexBy M.id <$> M.listModels
  batches <- groupByKey J.order_line_id <$> J.listJobs
  balances <- indexBy V.order_line_id <$> rows (query $ select Star $
    from (view (relation #order_line_stock))) ()
  let make o = do
        partner <- lookupRow "Клиент" (clients $ O.client_id o)
        worker <- lookupRow "Менеджер" (staff $ O.manager_id o)
        assemble o partner worker models balances batches (items $ O.id o)
  traverse make orders

sale :: Id O.CustomerOrder -> DbAct Sale
sale key = do
  order <- require "Заказ" $ O.getOrder key
  partner <- require "Клиент" $ C.getClient (O.client_id order)
  worker <- require "Менеджер" $ E.getEmployee (O.manager_id order)
  models <- indexBy M.id <$> M.listModels
  balances <- indexBy V.order_line_id <$> V.orderLineStock key
  batches <- groupByKey J.order_line_id <$> rows jobsForOrder (Only key)
  L.orderLines key >>= assemble order partner worker models balances batches
  where
    jobsForOrder = query $ select (DotStar #j) $ orderBy [Asc (#j ! #id)] $
      where_ (#l ! #order_id .== param @1) $ from $
      table (#electronics ! #production_jobs `as` #j)
        & innerJoin (table (#electronics ! #order_lines `as` #l)) (#l ! #id .== #j ! #order_line_id)

assemble :: O.CustomerOrder -> C.Client -> E.Employee
         -> (Id M.DeviceModel -> Maybe M.DeviceModel)
         -> (Id L.OrderLine -> Maybe V.OrderLineStock)
         -> (Id L.OrderLine -> [J.ProductionJob]) -> [L.OrderLine] -> DbAct Sale
assemble o c e models balances batches items = do
  let position l = Position l <$> lookupRow "Модель" (models $ L.model_id l)
                         <*> lookupRow "Остаток" (balances $ L.id l)
                         <*> pure (batches $ L.id l)
  Sale o c e <$> (documentLines items >>= traverse position)

create :: (O.OrderDetails, [O.LineDetails]) -> DbAct (Id O.CustomerOrder)
create (details@(O.OrderDetails key _ _), items) = do
  _ <- require "Клиент" (C.getClient key)
  O.id . fst <$> O.placeOrder details items

changeStatus :: Id O.CustomerOrder -> (OrderStatus, Maybe Text) -> DbAct ()
changeStatus key = void . uncurry (O.setOrderStatus key)

-- Читаем остатки после записи, до фиксации транзакции.
refresh :: (Sale -> OrderStatus) -> Id O.CustomerOrder -> DbAct a -> DbAct a
refresh status key write = do
  result <- write
  current <- sale key
  let next = status current
  when (next /= O.status (header current)) $ changeStatus key (next, Nothing)
  pure result
