{-# LANGUAGE DataKinds         #-}
{-# LANGUAGE DeriveAnyClass    #-}
{-# LANGUAGE DeriveGeneric     #-}
{-# LANGUAGE OverloadedLabels  #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TypeApplications  #-}
{- HLINT ignore "Use newtype instead of data" -}
module Db.Advanced.Catalog where

import           Control.Monad         (forM_)

import           Data.Int              (Int32)
import           Data.Scientific       (Scientific)
import qualified Data.Set              as Set
import           Data.Text             (Text)

import           Db.Advanced.Common
import           Db.Interface
import           Db.Interface.Actions
import qualified Db.Types.BomItems     as I
import qualified Db.Types.BomVersions  as B
import           Db.Types.Common
import qualified Db.Types.Components   as C
import qualified Db.Types.DeviceModels as M
import qualified Db.Types.Units        as U
import qualified Db.Types.Views        as V
import           Db.Utility

import qualified GHC.Generics          as G

import qualified Generics.SOP          as SOP

import           Squeal.PostgreSQL

data Part = Part C.Component U.Unit
data Norm = Norm Part Scientific
data PartRef = PartRef
  { component_id :: Id C.Component
  }
  deriving (G.Generic, SOP.Generic, SOP.HasDatatypeInfo)

usedParts :: DbAct (Set.Set (Id C.Component))
usedParts = do
  refs <- rows (query $ selectDistinct (#component_id `as` #component_id)
    $ from (table (relation #bom_items))) ()
  orders <- rows (query $ selectDistinct (#component_id `as` #component_id)
    $ from (table (relation #purchase_lines))) ()
  moves <- rows (query $ selectDistinct (#component_id `as` #component_id)
    $ from (table (relation #component_movements))) ()
  pure (Set.fromList $ map component_id (refs ++ orders ++ moves))

partId :: Part -> Id C.Component
partId (Part c _) = C.id c

parts :: DbAct [Part]
parts = do
  units <- indexBy U.code <$> U.listUnits
  components <- C.listComponents
  traverse (\c -> Part c <$> lookupRow "Единица измерения" (units $ C.unit_code c)) components

balances :: DbAct (Id C.Component -> Scientific)
balances = do
  stock <- V.componentStock
  let byPart = indexBy fst [(k, q) | V.ComponentStock k q <- stock]
  pure (maybe 0 snd . byPart)

versions :: DbAct [B.BomVersion]
versions = readTable #bom_versions id ()

model :: Text -> DbAct M.DeviceModel
model code = require "Модель" $ optionalRow (query $ select Star $
  where_ (#code .== param @1) $ from (table (relation #device_models))) (Only code)

version :: Text -> Int -> DbAct B.BomVersion
version code n = do
  m <- model code
  B.modelVersions (M.id m) >>= matching "Версия" ((== n) . fromIntegral . B.version_no)

allItems :: DbAct [I.BomItem]
allItems = rows (query $ select Star $ orderBy [Asc #component_id] $
  from (table (relation #bom_items))) ()

norms :: [Part] -> [I.BomItem] -> DbAct [Norm]
norms catalog = traverse make
  where
    byId = indexBy partId catalog
    make i = do
      part <- lookupRow "Компонент" (byId $ I.component_id i)
      pure (Norm part $ I.quantity i)

composition :: B.BomVersion -> DbAct [Norm]
composition b = do
  catalog <- parts
  I.bomItems (B.id b) >>= norms catalog

modelCard :: Text -> DbAct (M.DeviceModel, [(B.BomVersion, [Norm])])
modelCard code = do
  m <- model code
  vs <- B.modelVersions (M.id m)
  catalog <- parts
  items <- groupByKey I.bom_id <$> rows (query $ select (DotStar #i) $
    orderBy [Asc (#i ! #component_id)] $ where_ (#v ! #model_id .== param @1) $ from $
    table (#electronics ! #bom_items `as` #i)
      & innerJoin (table (#electronics ! #bom_versions `as` #v)) (#v ! #id .== #i ! #bom_id)) (Only $ M.id m)
  let withItems b = (,) b <$> norms catalog (items $ B.id b)
  (,) m <$> traverse withItems vs

replaceItems :: (Id B.BomVersion, [(Id C.Component, Scientific)]) -> DbAct ()
replaceItems (key, items) = do
  old <- I.bomItems key
  forM_ old (I.removeBomItem key . I.component_id)
  forM_ items (uncurry (I.addBomItem key))

partDirectory :: DbAct ([Part], Set.Set (Id C.Component))
partDirectory = (,) <$> parts <*> usedParts

modelDirectory :: DbAct ([M.DeviceModel], [B.BomVersion])
modelDirectory = (,) <$> M.listModels <*> versions

draft :: Text -> Int -> DbAct (B.BomVersion, [C.Component])
draft code n = (,) <$> version code n <*> C.listComponents

versionItems :: Text -> Int -> DbAct (B.BomVersion, [Norm])
versionItems code n = do
  b <- version code n
  (,) b <$> composition b

supplyNorms :: Text -> Int -> DbAct ([Norm], Id C.Component -> Scientific)
supplyNorms code n = (,) <$> (version code n >>= composition) <*> balances

editModel :: Text -> M.ModelDetails -> DbAct M.DeviceModel
editModel code details = model code >>= flip M.updateModel details . M.id

addVersion :: Text -> Int32 -> DbAct B.BomVersion
addVersion code n = model code >>= flip B.createBomVersion n . M.id
