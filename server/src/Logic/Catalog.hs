{-# LANGUAGE OverloadedStrings #-}
module Logic.Catalog where

import           Data.Char             (isSpace)
import           Data.List             (sortOn)
import           Data.Maybe            (isJust, listToMaybe)
import           Data.Ord              (Down (..))
import           Data.Scientific       (Scientific)
import qualified Data.Set              as Set
import           Data.Text             (Text)
import qualified Data.Text             as T

import qualified Db.Advanced.Catalog   as D
import           Db.Advanced.Common    (groupByKey)
import qualified Db.Types.BomVersions  as B
import qualified Db.Types.Clients      as C
import           Db.Types.Common
import qualified Db.Types.Components   as Part
import qualified Db.Types.DeviceModels as M
import qualified Db.Types.Suppliers    as S
import qualified Db.Types.Units        as U

import           Logic.Common

import qualified Protocol              as P
import qualified Protocol.Catalog      as P
import qualified Protocol.Production   as P

client :: C.Client -> P.DirectoryEntry P.ContactDetails
client (C.Client k name phone email) = P.DirectoryEntry (handle k) (P.ContactDetails name phone email)

supplier :: S.Supplier -> P.DirectoryEntry P.ContactDetails
supplier (S.Supplier k name phone email) = P.DirectoryEntry (handle k) (P.ContactDetails name phone email)

contact :: P.ContactDetails -> Result C.ContactDetails
contact (P.ContactDetails name phone email) = do
  let address = optionalText email
      valid a = not (T.any isSpace a) && case T.splitOn "@" a of
        [local, domain] -> not (T.null local) && T.any (== '.') (T.dropEnd 1 $ T.drop 1 domain)
        _               -> False
  validate (maybe True valid address) "Некорректный адрес почты"
  C.ContactDetails <$> required name <*> required phone <*> pure address

item :: D.Part -> P.Item
item (D.Part c unit) = P.Item (Part.sku c) (Part.name c) (U.name unit)

parts :: ([D.Part], Set.Set (Id Part.Component)) -> [P.Part]
parts (catalog, used) =
  [P.Part (Part.sku c) (Part.name c) (U.code u) (U.name u) (Set.member (Part.id c) used)
  | D.Part c u <- catalog]

partDetails :: P.PartInput -> Result Part.ComponentDetails
partDetails (P.PartInput sku name unit) =
  Part.ComponentDetails <$> required sku <*> required name <*> required unit

editPart :: Text -> P.PartInput -> ([D.Part], Set.Set (Id Part.Component))
         -> Result (Id Part.Component, Part.ComponentDetails)
editPart sku input (catalog, used) = do
  D.Part c u <- findRow "Компонент" ((== sku) . P.iSku . item) catalog
  details@(Part.ComponentDetails _ _ unit) <- partDetails input
  ensure (unit == U.code u || Set.notMember (Part.id c) used) "Нельзя менять единицу используемого компонента"
  pure (Part.id c, details)

modelDetails :: P.ModelInput -> Result M.ModelDetails
modelDetails (P.ModelInput code name desc) =
  M.ModelDetails <$> required code <*> required name <*> pure (optionalText desc)

released :: [B.BomVersion] -> [B.BomVersion]
released = sortOn (Down . B.version_no) . filter B.released

models :: ([M.DeviceModel], [B.BomVersion]) -> [P.DeviceSummary]
models (catalog, vs) =
  let byModel = groupByKey B.model_id (released vs)
      latest m = fromIntegral . B.version_no <$> listToMaybe (byModel $ M.id m)
  in [P.DeviceSummary (M.code m) (M.name m) (M.description m) (latest m) | m <- catalog]

modelCard :: (M.DeviceModel, [(B.BomVersion, [D.Norm])]) -> P.DeviceDetail
modelCard (m, vs) = P.DeviceDetail (M.code m) (M.name m) (M.description m)
  [P.Version (fromIntegral $ B.version_no b) (B.released b) (map row ns)
  | (b, ns) <- sortOn (Down . B.version_no . fst) vs]
  where row (D.Norm p q) = let P.Item sku name unit = item p in P.BomItem sku name unit (quantity q)

supplyNorms :: ([D.Norm], Id Part.Component -> Scientific) -> [P.SupplyNorm]
supplyNorms (ns, balance) =
  [P.SupplyNorm sku name unit (quantity q) (quantity $ balance $ D.partId p)
  | D.Norm p q <- ns, let P.Item sku name unit = item p]

composition :: P.Composition -> (B.BomVersion, [Part.Component])
            -> Result (Id B.BomVersion, [(Id Part.Component, Scientific)])
composition (P.Composition ns) (b, catalog) = do
  ensure (not $ B.released b) "Утверждённая версия неизменяема"
  unique (map P.nSku ns)
  let resolve (P.Norm sku q) = do
        part <- findRow "Компонент" ((== sku) . Part.sku) catalog
        (,) (Part.id part) <$> amount q
  (,) (B.id b) <$> traverse resolve ns

release :: (B.BomVersion, [D.Norm]) -> Result (Id B.BomVersion)
release (b, ns) = do
  ensure (not $ B.released b) "Версия уже утверждена"
  ensure (not $ null ns) "Нельзя утвердить пустую спецификацию"
  pure (B.id b)

modelChoices :: ([M.DeviceModel], [B.BomVersion]) -> [P.ModelChoice]
modelChoices catalog =
  [P.ModelChoice code name (isJust latest)
  | P.DeviceSummary code name _ latest <- models catalog]

unitChoice :: U.Unit -> P.UnitChoice
unitChoice (U.Unit code name) = P.UnitChoice code name
