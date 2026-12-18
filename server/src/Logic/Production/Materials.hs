module Logic.Production.Materials where

import           Data.List                   (foldl')
import           Data.Scientific             (Scientific)

import qualified Db.Advanced.Catalog         as C
import qualified Db.Advanced.Production      as D
import qualified Db.Types.ComponentMovements as M
import           Db.Types.Enums
import qualified Db.Types.ProductionJobs     as J

import           Logic.Catalog               (item)
import           Logic.Common

import qualified Protocol                    as P
import qualified Protocol.Production         as P

data Balance = Balance
  { part     :: C.Part
  , norm     :: Scientific
  , needed   :: Maybe Scientific
  , issued   :: Scientific
  , returned :: Scientific
  , consumed :: Scientific
  }

net :: Balance -> Scientific
net m = issued m - returned m

remaining :: Balance -> Maybe Scientific
remaining m = (\q -> max 0 (q - net m)) <$> needed m

returnLimit :: Balance -> Scientific
returnLimit m = max 0 (net m - consumed m)

materials :: D.Work -> [Balance]
materials (D.Work b repair) = map balance (D.requirements b)
  where
    job = D.job b
    moves = maybe (D.movements b) D.extraParts repair
    balance (C.Norm p q) =
      let count kind = sum [M.quantity m | m <- moves, M.component_id m == C.partId p, M.kind m == kind]
          (planned, used) = case repair of
            Nothing -> (Just $ q * fromIntegral (J.planned_qty job), q * fromIntegral (J.produced_qty job))
            Just _  -> (Nothing, 0)
      in Balance p q planned (count ComponentIssue) (count ComponentReturn) used

-- Деление в Rational сохраняет точную границу для дробных норм.
available :: D.Batch -> Int
available b = case materials (D.Work b Nothing) of
  [] -> 0
  ms -> fromInteger $ foldl' limit (toInteger $ J.planned_qty $ D.job b) ms
  where limit n m = min n (floor $ toRational (net m) / toRational (norm m))

material :: Balance -> P.Material
material m = P.Material sku name unit (quantity $ norm m) (quantity <$> needed m)
  (quantity $ issued m) (quantity $ returned m) (quantity $ net m) (quantity <$> remaining m)
  where P.Item sku name unit = item (part m)
