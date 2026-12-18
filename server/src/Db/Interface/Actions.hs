{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Interface.Actions where

import           Control.Monad.Catch

import           Data.Text           (Text)

import           Db.Interface.Error
import           Db.Interface.Type
import           Db.Types

import           GHC.TypeLits

import           Squeal.PostgreSQL

rows :: Statement DB input row -> input -> DbAct [row]
rows statement input = DbAct (executeParams statement input >>= getRows)

optionalRow :: Statement DB input row -> input -> DbAct (Maybe row)
optionalRow statement input = DbAct (executeParams statement input >>= firstRow)

require :: Text -> DbAct (Maybe a) -> DbAct a
require entity action = action >>= maybe (DbAct $ throwM $ RowUnavailable entity) pure

reject :: Text -> DbAct a
reject message = DbAct (throwM (InvalidOperation message))

affected :: Statement DB input () -> input -> DbAct Bool
affected statement input = DbAct $ do
  affectedRows <- executeParams statement input >>= cmdTuples
  pure (affectedRows == Just 1)

relation :: KnownSymbol name => Alias name -> Aliased (QualifiedAlias "electronics") (name ::: name)
relation name = QualifiedAlias `As` name

invalid :: Text -> DbAct a
invalid message = DbAct (throwM (InvalidInput message))
