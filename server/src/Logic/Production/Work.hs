{-# LANGUAGE OverloadedStrings #-}
module Logic.Production.Work where

import           Data.Int                   (Int32)
import           Data.List                  (sortOn)
import           Data.Maybe                 (fromMaybe, mapMaybe)
import           Data.Text                  (Text)

import qualified Db.Advanced.Production     as D
import           Db.Interface.Error
import qualified Db.Types.BomVersions       as B
import           Db.Types.Common
import qualified Db.Types.CustomerOrders    as O
import qualified Db.Types.Employees         as E
import           Db.Types.Enums
import qualified Db.Types.ProductionJobs    as J
import qualified Db.Types.QualityChecks     as Q
import qualified Db.Types.ReworkJobs        as R

import           Logic.Common
import           Logic.Production.Materials
import           Logic.Production.Planning
import           Logic.Sales                (requireWorking)

import qualified Protocol                   as P
import qualified Protocol.Production        as P

reworkStatus :: ReworkStatus -> P.ReworkStatus
reworkStatus ReworkAssigned      = P.Assigned
reworkStatus ReworkInProgress    = P.InProgress
reworkStatus ReworkAwaitingCheck = P.AwaitingCheck
reworkStatus ReworkCompleted     = P.ReworkCompleted

works :: D.Batch -> [D.Work]
works b = D.Work b Nothing : [D.Work b (Just r) | r <- mapMaybe D.followUp (D.checks b)]

target :: D.Work -> D.Target
target (D.Work b Nothing)  = Left (J.id $ D.job b)
target (D.Work _ (Just r)) = Right (R.id $ D.rework r)

workInfo :: D.Work -> P.Work
workInfo (D.Work b Nothing)  = P.Assembly (number $ J.id $ D.job b) (jobStatus $ J.status $ D.job b)
workInfo (D.Work _ (Just r)) = P.RepairWork (number $ R.id $ D.rework r) (reworkStatus $ R.status $ D.rework r)

worker :: D.Work -> E.Employee
worker (D.Work b r) = maybe (D.assignee b) D.technician r

volume :: D.Work -> Int
volume (D.Work b r) = fromIntegral $ maybe (J.planned_qty $ D.job b) (R.quantity . D.rework) r

defect :: D.Repair -> Text
defect = fromMaybe "" . Q.defect_note . D.source

ready :: D.Work -> Bool
ready (D.Work b Nothing) = available b > 0
ready _                  = True

assignments :: Id E.Employee -> [D.Batch] -> [P.AssignmentSummary]
assignments actor bs = sortOn P.asDueOn
  [P.AssignmentSummary (workInfo w) (number $ O.id o) (O.due_on o) (device $ D.deviceModel b)
    (volume w) (O.pause_reason o) (ready w)
  | b <- bs, let o = D.order b, w <- works b, E.id (worker w) == actor]

own :: Id E.Employee -> D.Work -> Result ()
own actor w
  | E.id (worker w) == actor = Right ()
  | otherwise = Left (RowUnavailable "Задание")

assignment :: Id E.Employee -> D.Work -> Result P.Assignment
assignment actor w@(D.Work b repair) = do
  own actor w
  let o = D.order b
      details = case repair of
        Nothing -> P.AssemblyDetails (jobStatus $ J.status $ D.job b) (available b)
        Just r -> P.RepairDetails (reworkStatus $ R.status $ D.rework r)
          (number $ Q.id $ D.source r) (defect r) (R.work_description $ D.rework r)
      blocked | J.status (D.job b) `elem` [JobPlanned, JobAssembling] && not (ready w) =
                  Just "Недостаточно компонентов для сборки одного устройства"
              | otherwise = Nothing
  pure $ P.Assignment (number $ O.id o) (O.due_on o) (device $ D.deviceModel b) (volume w)
    (O.pause_reason o) (fromIntegral $ B.version_no $ D.specification b)
    (map material $ materials w) details blocked

start :: Id E.Employee -> D.Work -> Result D.Target
start actor w@(D.Work b repair) = do
  own actor w
  requireWorking (D.order b)
  case repair of
    Nothing -> do
      ensure (J.status (D.job b) == JobPlanned) "Сборка не ожидает старта"
      ensure (ready w) "Для начала сборки нужен хотя бы один комплект"
    Just r -> ensure (R.status (D.rework r) == ReworkAssigned) "Доработка не ожидает старта"
  pure (target w)

finishJob :: Id E.Employee -> P.Output -> D.Batch -> Result Int32
finishJob actor (P.Output qty) b = do
  own actor (D.Work b Nothing)
  requireWorking (D.order b)
  ensure (J.status (D.job b) == JobAssembling) "Задание не на этапе сборки"
  count <- positive qty
  ensure (qty <= available b) "Выпуск превышает план или количество выданных комплектов"
  pure count

finishRepair :: Id E.Employee -> D.Work -> Result (Id R.ReworkJob)
finishRepair actor w@(D.Work b repair) = do
  own actor w
  requireWorking (D.order b)
  case repair of
    Just r | R.status (D.rework r) == ReworkInProgress -> pure $ R.id $ D.rework r
    _                                                  -> reject "Доработка не выполняется"
