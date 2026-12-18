{-# LANGUAGE OverloadedStrings #-}
module Logic.Quality where

import           Data.List                  (find, sortOn)
import           Data.Maybe                 (isNothing)
import           Data.Ord                   (Down (..))
import           Data.Time                  (TimeZone)

import qualified Db.Advanced.Production     as D
import           Db.Types.Common
import qualified Db.Types.CustomerOrders    as O
import qualified Db.Types.Employees         as E
import           Db.Types.Enums
import qualified Db.Types.ProductionJobs    as J
import qualified Db.Types.QualityChecks     as Q
import qualified Db.Types.ReworkJobs        as R

import           Logic.Common
import           Logic.Production.Materials
import           Logic.Production.Work
import           Logic.Sales                (requireWorking)

import qualified Protocol.Production        as P

pending :: D.Work -> Bool
pending (D.Work b repair) =
  J.status (D.job b) == JobQuality && maybe True ((== ReworkAwaitingCheck) . R.status . D.rework) repair
  && all ((/= key) . Q.rework_job_id . D.result) (D.checks b)
  where key = R.id . D.rework <$> repair

cycleNo :: D.Work -> Int
cycleNo (D.Work _ r) = maybe 0 ((+1) . fromIntegral . Q.cycle_no . D.source) r

checkQty :: D.Work -> Int
checkQty (D.Work b r) = fromIntegral $ maybe (J.produced_qty $ D.job b) (R.quantity . D.rework) r

queue :: [D.Batch] -> [P.QueuedCheck]
queue bs = sortOn P.qcDueOn
  [P.QueuedCheck (source w) (number $ O.id o) (O.due_on o) (device $ D.deviceModel b)
    (E.full_name $ worker w) (checkQty w) (cycleNo w) (O.pause_reason o)
  | b <- bs, let o = D.order b, w <- works b, pending w]
  where
    source (D.Work b r) = maybe (P.InitialCheck jobNum) (P.Recheck jobNum . number . R.id . D.rework) r
      where jobNum = number $ J.id $ D.job b

checkTarget :: D.Work -> Result P.CheckTarget
checkTarget w@(D.Work b repair) = do
  ensure (pending w) "Задание не ожидает проверки"
  let job = D.job b
      limit = fromIntegral $ J.max_rework_cycles job
      info r = P.RecheckInfo (number $ J.id job) (defect r) (R.work_description $ D.rework r)
  pure $ P.CheckTarget (info <$> repair) (number $ O.id $ D.order b) (device $ D.deviceModel b)
    (E.full_name $ worker w) (checkQty w) (cycleNo w) limit (cycleNo w < limit)
    (O.pause_reason $ D.order b)

check :: Id E.Employee -> P.Check -> D.Work
      -> Result (Id J.ProductionJob, Maybe (Id R.ReworkJob), Q.CheckResult)
check actor (P.Check good rework scrap note) w@(D.Work b repair) = do
  requireWorking (D.order b)
  info <- checkTarget w
  let counts = [good, rework, scrap]
      reason = optionalText note
  validate (all (>= 0) counts && sum (map toInteger counts) == toInteger (checkQty w))
    "Проверка должна охватывать всю партию"
  validate (scrap + rework == 0 || not (isNothing reason)) "Укажите причину дефекта"
  ensure (rework == 0 || P.ctCanRework info) "Лимит доработок исчерпан"
  pure (J.id $ D.job b, R.id . D.rework <$> repair, Q.CheckResult actor
    (fromIntegral $ checkQty w) (fromIntegral good) (fromIntegral rework) (fromIntegral scrap) reason)

inspection :: TimeZone -> D.Batch -> D.Inspection -> P.Inspection
inspection zone b (D.Inspection q employee accepted repair) = P.Inspection
  (fromIntegral $ Q.cycle_no q) (timestamp zone $ Q.checked_at q) (E.full_name employee)
  (fromIntegral $ Q.checked_qty q) (fromIntegral $ Q.good_qty q) (fromIntegral $ Q.rework_qty q)
  (fromIntegral $ Q.scrap_qty q) (Q.defect_note q) accepted followUp
  where
    followUp | Q.rework_qty q == 0 = P.NoRework
             | otherwise = maybe P.NeedsAssignment (P.AssignedRework . details) repair
    details r = let job = D.rework r in P.Rework (number $ R.id job) (E.full_name $ D.technician r)
      (reworkStatus $ R.status job) (R.work_description job) (fromIntegral $ R.quantity job)
      (map material $ materials $ D.Work b (Just r))

checkHistory :: TimeZone -> [D.Batch] -> [P.CheckHistoryEntry]
checkHistory zone bs =
  [P.CheckHistoryEntry (number $ Q.id q) (number $ J.id $ D.job b) (number $ O.id $ D.order b)
     (fromIntegral $ Q.cycle_no q) (timestamp zone $ Q.checked_at q) (E.full_name $ D.inspector i)
     (fromIntegral $ Q.good_qty q) (fromIntegral $ Q.rework_qty q) (fromIntegral $ Q.scrap_qty q)
  | (b, i) <- sortOn (Down . Q.checked_at . D.result . snd) [(b,i) | b <- bs, i <- D.checks b]
  , let q = D.result i]

checkReport :: TimeZone -> (D.Batch, D.Inspection) -> P.CheckReport
checkReport zone (b, i) = P.CheckReport (number $ J.id $ D.job b) (number $ O.id $ D.order b)
  (device $ D.deviceModel b) previous (inspection zone b i)
  where
    previous = do
      key <- Q.rework_job_id $ D.result i
      source <- find ((== Just key) . fmap (R.id . D.rework) . D.followUp) (D.checks b)
      pure (number $ Q.id $ D.result source)
