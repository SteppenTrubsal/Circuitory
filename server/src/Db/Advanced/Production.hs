{-# LANGUAGE DataKinds #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TypeApplications #-}
module Db.Advanced.Production where

import           Data.Maybe                  (catMaybes)
import qualified Data.Set                    as Set

import           Db.Advanced.Catalog         hiding (model, version)
import           Db.Advanced.Common
import qualified Db.Advanced.Employee        as Staff
import           Db.Advanced.Sales           (orderLines)
import qualified Db.Advanced.Sales           as Sales
import           Db.Interface
import           Db.Interface.Actions
import qualified Db.Types.BomItems           as I
import qualified Db.Types.BomVersions        as B
import           Db.Types.Common
import qualified Db.Types.ComponentMovements as CM
import qualified Db.Types.CustomerOrders     as O
import qualified Db.Types.DeviceModels       as M
import qualified Db.Types.Employees          as E
import qualified Db.Types.OrderLines         as L
import qualified Db.Types.ProductionJobs     as J
import qualified Db.Types.ProductMovements   as PM
import qualified Db.Types.QualityChecks      as Q
import qualified Db.Types.ReworkJobs         as R
import           Db.Utility

import           Squeal.PostgreSQL

data Batch = Batch
  { job           :: J.ProductionJob
  , order         :: O.CustomerOrder
  , deviceModel   :: M.DeviceModel
  , specification :: B.BomVersion
  , assignee      :: E.Employee
  , requirements  :: [Norm]
  , movements     :: [CM.ComponentMovement]
  , checks        :: [Inspection]
  }

data Inspection = Inspection
  { result    :: Q.QualityCheck
  , inspector :: E.Employee
  , accepted  :: Bool
  , followUp  :: Maybe Repair
  }

data Repair = Repair
  { rework     :: R.ReworkJob
  , source     :: Q.QualityCheck
  , technician :: E.Employee
  , extraParts :: [CM.ComponentMovement]
  }

type Target = Either (Id J.ProductionJob) (Id R.ReworkJob)
data Work = Work Batch (Maybe Repair)

allChecks :: DbAct [Q.QualityCheck]
allChecks = readTable #quality_checks id ()

allReworks :: DbAct [R.ReworkJob]
allReworks = readTable #rework_jobs id ()

componentLog :: DbAct [CM.ComponentMovement]
componentLog = readTable #component_movements id ()

productLog :: DbAct [PM.ProductMovement]
productLog = readTable #product_movements id ()

-- Для списков читаем связанные таблицы пакетно. Для одной партии
-- ограничиваем журналы заданием и строкой заказа.
batches :: DbAct [Batch]
batches = do
  jobs <- J.listJobs
  linesById <- indexBy L.id <$> orderLines
  orders <- indexBy O.id <$> O.listOrders
  models <- indexBy M.id <$> M.listModels
  specs <- indexBy B.id <$> versions
  items <- groupByKey I.bom_id <$> allItems
  catalog <- parts
  load <- batchLoader <$> E.listEmployees <*> allChecks <*> allReworks <*> componentLog <*> productLog
  let resolve = norms catalog
      build j = do
        l <- lookupRow "Строка заказа" $ linesById (J.order_line_id j)
        o <- lookupRow "Заказ" $ orders (L.order_id l)
        m <- lookupRow "Модель" $ models (J.model_id j)
        b <- lookupRow "Спецификация" $ specs (J.bom_id j)
        ns <- resolve (items $ B.id b)
        load j o m b ns
  traverse build jobs

batch :: Id J.ProductionJob -> DbAct Batch
batch key = do
  j <- require "Задание" $ J.getJob key
  l <- require "Строка заказа" $ L.getOrderLine (J.order_line_id j)
  o <- require "Заказ" $ O.getOrder (L.order_id l)
  m <- require "Модель" $ M.getModel (J.model_id j)
  b <- require "Спецификация" $ B.getBomVersion (J.bom_id j)
  ns <- composition b
  assembly <- CM.jobMovements key
  repairs <- rows repairMovements (Only key)
  load <- batchLoader <$> E.listEmployees <*> Q.checksForJob key <*> R.reworksForJob key
                      <*> pure (assembly ++ repairs) <*> PM.lineMovements (L.id l)
  load j o m b ns
  where
    repairMovements = query $ select (DotStar #m) $
      where_ (#r ! #production_job_id .== param @1) $ from $
      table (#electronics ! #component_movements `as` #m)
        & innerJoin (table (#electronics ! #rework_jobs `as` #r)) (#m ! #rework_job_id .== (#r ! #id))

batchLoader :: [E.Employee] -> [Q.QualityCheck] -> [R.ReworkJob]
            -> [CM.ComponentMovement] -> [PM.ProductMovement]
            -> J.ProductionJob -> O.CustomerOrder -> M.DeviceModel -> B.BomVersion -> [Norm] -> DbAct Batch
batchLoader staff tests repairs materials products =
  let employees = indexBy E.id staff
      worker = lookupRow "Сотрудник" . employees
      byJob = groupByKey Q.production_job_id tests
      byCheck = indexBy R.source_check_id repairs
      assembly = groupByKey CM.production_job_id materials
      extra = groupByKey CM.rework_job_id materials
      receipts = Set.fromList $ catMaybes $ map PM.quality_check_id products
      repair q r = Repair r q <$> worker (R.assignee_id r) <*> pure (extra $ Just $ R.id r)
      inspection q = Inspection q <$> worker (Q.inspector_id q)
        <*> pure (Set.member (Q.id q) receipts) <*> traverse (repair q) (byCheck $ Q.id q)
  in \j o m b ns -> Batch j o m b <$> worker (J.assignee_id j) <*> pure ns
      <*> pure (assembly $ Just $ J.id j) <*> traverse inspection (byJob $ J.id j)

work :: Target -> DbAct Work
work (Left key) = Work <$> batch key <*> pure Nothing
work (Right key) = do
  r <- require "Доработка" $ R.getRework key
  b <- batch (R.production_job_id r)
  assignment <- matching "Доработка" ((== key) . R.id . rework) (catMaybes $ map followUp $ checks b)
  pure (Work b $ Just assignment)

inspectionById :: Id Q.QualityCheck -> DbAct (Batch, Inspection)
inspectionById key = do
  q <- require "Проверка" $ Q.getCheck key
  b <- batch (Q.production_job_id q)
  (,) b <$> matching "Проверка" ((== key) . Q.id . result) (checks b)

planning :: DbAct ([Sales.Sale], [B.BomVersion], [Q.QualityCheck])
planning = (,,) <$> Sales.sales <*> versions <*> allChecks

orderChecks :: Id O.CustomerOrder -> DbAct [Q.QualityCheck]
orderChecks key = rows (query $ select (DotStar #q) $
  where_ (#l ! #order_id .== param @1) $ from $
  table (#electronics ! #quality_checks `as` #q)
    & innerJoin (table (#electronics ! #production_jobs `as` #j)) (#q ! #production_job_id .== #j ! #id)
    & innerJoin (table (#electronics ! #order_lines `as` #l)) (#j ! #order_line_id .== #l ! #id)) (Only key)

positions :: Id O.CustomerOrder -> DbAct (Sales.Sale, [B.BomVersion], [Q.QualityCheck], [E.Employee])
positions key = (,,,) <$> Sales.sale key <*> versions <*> orderChecks key <*> E.listEmployees

planData :: Id O.CustomerOrder -> DbAct (Sales.Sale, [B.BomVersion], [Q.QualityCheck], [Staff.Profile])
planData key = (,,,) <$> Sales.sale key <*> versions <*> orderChecks key <*> Staff.profiles

repairData :: Id Q.QualityCheck -> DbAct ((Batch, Inspection), [Staff.Profile])
repairData key = (,) <$> inspectionById key <*> Staff.profiles
