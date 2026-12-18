{-# LANGUAGE OverloadedStrings #-}
module Logic.Production where

import           Data.List                  (sortOn)
import           Data.Maybe                 (fromMaybe, isJust, isNothing)
import           Data.Text                  (Text)
import           Data.Time                  (TimeZone)

import           Db.Advanced.Employee       (Profile)
import qualified Db.Advanced.Production     as D
import qualified Db.Types.BomVersions       as B
import           Db.Types.Common
import qualified Db.Types.CustomerOrders    as O
import qualified Db.Types.Employees         as E
import           Db.Types.Enums
import qualified Db.Types.ProductionJobs    as J
import qualified Db.Types.QualityChecks     as Q
import qualified Db.Types.ReworkJobs        as R

import           Logic.Common
import           Logic.Employee             (assemblerId)
import           Logic.Production.Materials
import           Logic.Production.Planning
import           Logic.Production.Work
import           Logic.Quality              (inspection, pending)
import           Logic.Sales                (requireWorking)

import qualified Protocol.Production        as P

goodQty, accountedQty, acceptedQty, openReworks :: D.Batch -> Int
goodQty = sum . map (fromIntegral . Q.good_qty . D.result) . D.checks
accountedQty b = goodQty b + sum (map (fromIntegral . Q.scrap_qty . D.result) $ D.checks b)
acceptedQty = sum . map (fromIntegral . Q.good_qty . D.result) . filter D.accepted . D.checks
openReworks b = length [() | i <- D.checks b, Q.rework_qty (D.result i) > 0,
                        maybe True ((/= ReworkCompleted) . R.status . D.rework) (D.followUp i)]

closure :: D.Batch -> P.Closure
closure b
  | J.status j == JobCompleted = P.Closed
  | O.status (D.order b) == OrderPaused = P.CannotClose "Заказ приостановлен"
  | J.status j /= JobQuality || J.produced_qty j <= 0 = P.CannotClose "Сборка не завершена"
  | openReworks b > 0 = P.CannotClose "Есть незавершённые доработки"
  | fromIntegral (J.produced_qty j) /= accountedQty b = P.CannotClose "Ожидается проверка"
  | acceptedQty b /= goodQty b = P.CannotClose "Ожидается приёмка продукции"
  | otherwise = P.ReadyToClose
  where j = D.job b

nextStep :: D.Batch -> Maybe Text
nextStep b
  | isJust (O.pause_reason $ D.order b) = Just "Заказ приостановлен"
  | J.status (D.job b) == JobPaused = Just "Возобновить задание"
  | J.status (D.job b) == JobPlanned =
      Just $ if available b > 0 then "Начать сборку" else "Выдать компоненты"
  | J.status (D.job b) == JobAssembling = Just "Передать на проверку"
  | any pending (works b) = Just "Проверить выпуск"
  | any unassigned (D.checks b) = Just "Назначить доработку"
  | otherwise = case closure b of
      P.Closed             -> Nothing
      P.ReadyToClose       -> Just "Закрыть задание"
      P.CannotClose reason -> Just reason
  where unassigned i = Q.rework_qty (D.result i) > 0 && isNothing (D.followUp i)

jobSummary :: D.Batch -> P.JobSummary
jobSummary b = P.JobSummary (number $ J.id j) (number $ O.id $ D.order b) (device $ D.deviceModel b)
  (fromIntegral $ B.version_no $ D.specification b) (E.full_name $ D.assignee b)
  (jobStatus $ J.status j) (fromIntegral $ J.planned_qty j) (fromIntegral $ J.produced_qty j)
  (nextStep b) (O.pause_reason $ D.order b)
  where j = D.job b

jobCard :: TimeZone -> D.Batch -> P.Job
jobCard zone b = P.Job header (timestamp zone <$> J.started_at j) (timestamp zone <$> J.finished_at j)
  (map material $ materials $ D.Work b Nothing)
  [P.JobCheck (number $ Q.id $ D.result i) (inspection zone b i) | i <- D.checks b]
  (accountedQty b) (acceptedQty b) (openReworks b) (closure b)
  where
    j = D.job b
    header = P.JobHeader (number $ O.id $ D.order b) (device $ D.deviceModel b)
      (fromIntegral $ B.version_no $ D.specification b) (E.full_name $ D.assignee b)
      (jobStatus $ J.status j) (fromIntegral $ J.planned_qty j) (fromIntegral $ J.produced_qty j)
      (goodQty b) (O.pause_reason $ D.order b)

pauseJob :: D.Batch -> Result JobStatus
pauseJob b = do
  requireWorking (D.order b)
  ensure (J.status (D.job b) `elem` [JobPlanned, JobAssembling]) "Нельзя приостановить задание"
  pure JobPaused

resumeJob :: D.Batch -> Result JobStatus
resumeJob b = do
  requireWorking (D.order b)
  ensure (J.status (D.job b) == JobPaused) "Задание не приостановлено"
  pure $ if isNothing (J.started_at $ D.job b) then JobPlanned else JobAssembling

completeJob :: D.Batch -> Result (Id J.ProductionJob)
completeJob b = case closure b of
  P.ReadyToClose       -> pure (J.id $ D.job b)
  P.Closed             -> reject "Задание уже закрыто"
  P.CannotClose reason -> reject reason

reworks :: [D.Batch] -> [P.ReworkSummary]
reworks bs = sortOn (isJust . P.rsAssignment)
  [P.ReworkSummary (number $ J.id $ D.job b) (number $ Q.id q) (device $ D.deviceModel b)
    (fromIntegral $ Q.cycle_no q) (fromMaybe "" $ Q.defect_note q) (fromIntegral $ Q.rework_qty q)
    (assignmentInfo <$> D.followUp i) (O.pause_reason $ D.order b)
  | b <- bs, i <- D.checks b, let q = D.result i, Q.rework_qty q > 0]
  where assignmentInfo r = P.ReworkAssignment (E.full_name $ D.technician r) (reworkStatus $ R.status $ D.rework r)

assignRepair :: P.Repair -> ((D.Batch, D.Inspection), [Profile]) -> Result R.ReworkDetails
assignRepair (P.Repair login description) ((b, i), staff) = do
  requireWorking (D.order b)
  let q = D.result i
  ensure (J.status (D.job b) == JobQuality && Q.rework_qty q > 0 && isNothing (D.followUp i))
    "По этой проверке нельзя назначить доработку"
  actor <- assemblerId login staff
  R.ReworkDetails (Q.id q) actor (Q.rework_qty q) <$> required description
