{-# LANGUAGE OverloadedStrings #-}
module Logic.Production.Planning where

import           Data.Foldable           (toList)
import           Data.List               (sortOn)
import qualified Data.List.NonEmpty      as NE

import           Db.Advanced.Common      (groupByKey, indexBy)
import           Db.Advanced.Employee    (Profile)
import qualified Db.Advanced.Sales       as D
import qualified Db.Types.BomVersions    as B
import           Db.Types.Common
import qualified Db.Types.CustomerOrders as O
import qualified Db.Types.DeviceModels   as M
import qualified Db.Types.Employees      as E
import           Db.Types.Enums
import qualified Db.Types.OrderLines     as L
import qualified Db.Types.ProductionJobs as J
import qualified Db.Types.QualityChecks  as Q

import           Logic.Catalog           (released)
import           Logic.Common
import           Logic.Employee          (assemblerId)
import           Logic.Sales             (requireWorking, working)

import qualified Protocol                as P
import qualified Protocol.Production     as P

jobStatus :: JobStatus -> P.JobStatus
jobStatus JobPlanned    = P.Planned
jobStatus JobAssembling = P.Assembling
jobStatus JobQuality    = P.OnQualityControl
jobStatus JobPaused     = P.JobPaused
jobStatus JobCompleted  = P.JobCompleted

type Tests = Id J.ProductionJob -> [Q.QualityCheck]

coverage :: J.ProductionJob -> [Q.QualityCheck] -> Int
coverage job qs
  | J.status job == JobCompleted = sum (map (fromIntegral . Q.good_qty) qs)
  | otherwise = fromIntegral (J.planned_qty job) - sum (map (fromIntegral . Q.scrap_qty) qs)

demand :: Tests -> D.Position -> (Int, Int)
demand tests p = (covered, max 0 (fromIntegral (L.quantity $ D.line p) - covered))
  where covered = sum [coverage j (tests $ J.id j) | j <- D.jobs p]

planning :: ([D.Sale], [B.BomVersion], [Q.QualityCheck]) -> [P.Planning]
planning (orders, vs, qs) = sortOn P.pDueOn
  [P.Planning (number $ O.id o) (device $ D.model p) (fromIntegral $ L.quantity $ D.line p)
      covered missing (O.due_on o) (not $ null $ specs $ M.id $ D.model p) (O.pause_reason o)
  | s <- orders, let o = D.header s, working (O.status o) || O.status o == OrderPaused
  , p <- toList (D.positions s), let (covered, missing) = demand tests p, missing > 0]
  where
    specs = groupByKey B.model_id (released vs)
    tests = groupByKey Q.production_job_id qs

planningPositions :: (D.Sale, [B.BomVersion], [Q.QualityCheck], [E.Employee]) -> Result [P.PlanningPosition]
planningPositions (s, vs, qs, staff) = traverse position (toList $ D.positions s)
  where
    specs = groupByKey B.model_id (released vs)
    tests = groupByKey Q.production_job_id qs
    employees = indexBy E.id staff
    byVersion = indexBy B.id vs
    position p = do
      let (covered, missing) = demand tests p
          versions = map (fromIntegral . B.version_no) (specs $ M.id $ D.model p)
          action | missing == 0 = P.Covered
                 | not (working $ O.status $ D.header s) = P.PlanningUnavailable
                 | otherwise = maybe P.NeedsBom P.CanPlan (NE.nonEmpty versions)
      jobs <- traverse summary (D.jobs p)
      pure $ P.PlanningPosition (device $ D.model p) covered missing jobs action
    summary j = do
      b <- maybe (reject "Нет версии для задания") pure (byVersion $ J.bom_id j)
      e <- maybe (reject "Нет исполнителя задания") pure (employees $ J.assignee_id j)
      pure $ P.PlanJob (number $ J.id j) (fromIntegral $ B.version_no b)
        (E.full_name e) (jobStatus $ J.status j)
        (fromIntegral $ J.planned_qty j) (fromIntegral $ J.produced_qty j)
        (sum $ map (fromIntegral . Q.good_qty) $ tests $ J.id j)
        (sum $ map (fromIntegral . Q.scrap_qty) $ tests $ J.id j)

plan :: P.Plan -> (D.Sale, [B.BomVersion], [Q.QualityCheck], [Profile]) -> Result J.JobDetails
plan (P.Plan code version login qty cycles) (s, vs, qs, staff) = do
  requireWorking (D.header s)
  count <- positive qty
  validate (cycles >= 0 && cycles <= 10) "Число циклов должно быть от 0 до 10"
  worker <- assemblerId login staff
  p <- findRow "Позиция заказа" ((== code) . M.code . D.model) (toList $ D.positions s)
  spec <- findRow "Версия модели" (\v -> B.model_id v == M.id (D.model p)
                   && fromIntegral (B.version_no v) == version) vs
  ensure (B.released spec) "Спецификация ещё не утверждена"
  let (_, missing) = demand (groupByKey Q.production_job_id qs) p
  ensure (qty <= missing) "План превышает непокрытую потребность"
  pure (J.JobDetails (L.id $ D.line p) (B.id spec) worker count (fromIntegral cycles))
