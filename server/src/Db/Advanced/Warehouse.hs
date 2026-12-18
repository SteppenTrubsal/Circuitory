{-# LANGUAGE OverloadedStrings #-}
module Db.Advanced.Warehouse where

import           Data.Int                    (Int32)
import           Data.Scientific             (Scientific)

import           Db.Advanced.Catalog
import           Db.Advanced.Common
import           Db.Advanced.Production      (Batch, Target, Work, allReworks, batches, componentLog, productLog, work)
import qualified Db.Advanced.Purchase        as Buy
import qualified Db.Advanced.Sales           as Sales
import           Db.Interface
import           Db.Types.Common
import qualified Db.Types.ComponentMovements as CM
import           Db.Types.Components         (Component)
import qualified Db.Types.CustomerOrders     as O
import qualified Db.Types.DeviceModels       as M
import qualified Db.Types.Employees          as E
import           Db.Types.Enums
import qualified Db.Types.OrderLines         as L
import qualified Db.Types.ProductionJobs     as J
import qualified Db.Types.ProductMovements   as PM
import qualified Db.Types.PurchaseLines      as PL
import           Db.Types.Purchases          (Purchase)
import qualified Db.Types.QualityChecks      as Q
import qualified Db.Types.ReworkJobs         as R

type Acceptance = (Id O.CustomerOrder, Id Q.QualityCheck, Id L.OrderLine, Int32)

accept :: (Sales.Sale -> OrderStatus) -> Id E.Employee -> Acceptance -> DbAct (Id PM.ProductMovement)
accept status actor (orderKey, checkKey, lineKey, qty) =
  Sales.refresh status orderKey $ PM.id <$> PM.acceptProducts checkKey lineKey qty actor

ship :: (Sales.Sale -> OrderStatus) -> Id E.Employee -> Id O.CustomerOrder
     -> (Id L.OrderLine, Int32) -> DbAct (Id PM.ProductMovement)
ship status actor orderKey (lineKey, qty) =
  Sales.refresh status orderKey $ PM.id <$> PM.shipProducts lineKey qty actor

data Basis
  = Supply (Id Purchase)
  | Assembly (Id J.ProductionJob)
  | Repair (Id R.ReworkJob)

data ComponentEntry = ComponentEntry CM.ComponentMovement Part E.Employee (Maybe (Id O.CustomerOrder)) Basis
data ProductEntry = ProductEntry PM.ProductMovement M.DeviceModel E.Employee (Id O.CustomerOrder)

componentHistory :: DbAct [ComponentEntry]
componentHistory = do
  catalog <- indexBy partId <$> parts
  staff <- indexBy E.id <$> E.listEmployees
  positions <- indexBy L.id <$> Sales.orderLines
  jobs <- indexBy J.id <$> J.listJobs
  repairs <- indexBy R.id <$> allReworks
  purchases <- indexBy PL.id <$> Buy.purchaseLines
  let parent k = do
        j <- lookupRow "Задание" (jobs k)
        L.order_id <$> lookupRow "Строка заказа" (positions $ J.order_line_id j)
      basis m = case (CM.purchase_line_id m, CM.production_job_id m, CM.rework_job_id m) of
        (Just l, _, _) -> do
          line <- lookupRow "Строка закупки" (purchases l)
          pure (Nothing, Supply $ PL.purchase_id line)
        (_, Just j, _) -> do
          k <- parent j
          pure (Just k, Assembly j)
        (_, _, Just r) -> do
          repair <- lookupRow "Доработка" (repairs r)
          k <- parent (R.production_job_id repair)
          pure (Just k, Repair r)
        _ -> lookupRow "Основание движения" Nothing
      entry m = do
        c <- lookupRow "Компонент" (catalog $ CM.component_id m)
        e <- lookupRow "Кладовщик" (staff $ CM.storekeeper_id m)
        uncurry (ComponentEntry m c e) <$> basis m
  componentLog >>= traverse entry

productHistory :: DbAct [ProductEntry]
productHistory = do
  models <- indexBy M.id <$> M.listModels
  staff <- indexBy E.id <$> E.listEmployees
  positions <- indexBy L.id <$> Sales.orderLines
  let entry m = do
        l <- lookupRow "Строка заказа" (positions $ PM.order_line_id m)
        c <- lookupRow "Модель" (models $ L.model_id l)
        e <- lookupRow "Кладовщик" (staff $ PM.storekeeper_id m)
        pure (ProductEntry m c e $ L.order_id l)
  productLog >>= traverse entry

type Stock = Id Component -> Scientific

needs :: DbAct ([Batch], [Buy.Purchase], Stock)
needs = (,,) <$> batches <*> Buy.purchases <*> balances

materials :: DbAct ([Batch], Stock)
materials = (,) <$> batches <*> balances

transfer :: Target -> DbAct (Work, Stock)
transfer key = (,) <$> work key <*> balances

componentStock :: DbAct ([Part], Stock)
componentStock = (,) <$> parts <*> balances

productStock :: DbAct ([M.DeviceModel], [Sales.Sale])
productStock = (,) <$> M.listModels <*> Sales.sales
