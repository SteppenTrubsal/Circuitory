{-# LANGUAGE TypeApplications #-}
{-# LANGUAGE DataKinds        #-}
{-# LANGUAGE FlexibleContexts #-}
{-# LANGUAGE MonoLocalBinds   #-}
{-# LANGUAGE OverloadedLabels #-}
module Db.Utility where

import qualified Data.Text            as Text

import           Db.Interface.Actions
import           Db.Interface.Type
import           Db.Types
import           Db.Types.Common

import           GHC.TypeLits

import qualified Generics.SOP         as SOP

import           Squeal.PostgreSQL


readTable
  :: (Entity name tbl row fields rest, GenericParams DB params input xs)
  => Alias name -> (Filter name tbl params -> Filter name tbl params)
  -> input -> DbAct [row]
readTable name selection = rows $ query $ select Star $
  orderBy [Asc #id] $ selection $ from (table (relation name))

findById
  :: Entity name tbl row fields rest
  => Alias name -> Id row -> DbAct (Maybe row)
findById name key = optionalRow statement (Only key)
  where
    statement = query $ select Star $
      where_ (#id .== param @1) $ from (table (relation name))

insertRow
  :: (Entity name tbl row fields rest, GenericParams DB params input xs,
      SOP.SListI (TableToColumns tbl))
  => Alias name -> QueryClause '[] DB params (TableToColumns tbl) -> input -> DbAct row
insertRow name newValues input = require (Text.pack (symbolVal name)) $
  optionalRow (manipulation $ insertInto (relation name) newValues OnConflictDoRaise (Returning Star)) input

updateRow
  :: (Entity name tbl row fields rest, GenericParams DB params input xs, Updatable tbl updates)
  => Alias name
  -> NP (Aliased (Optional (Expression 'Ungrouped '[] '[] DB params (Source name tbl)))) updates
  -> Condition 'Ungrouped '[] '[] DB params (Source name tbl)
  -> input -> DbAct row
updateRow name changes condition input = require (Text.pack (symbolVal name)) $
  optionalRow (manipulation $ update (relation name) changes NoUsing condition (Returning Star)) input

insertRecord
  :: (Record name tbl row fields, GenericParams DB params input xs,
      SOP.SListI (TableToColumns tbl))
  => Alias name -> QueryClause '[] DB params (TableToColumns tbl) -> input -> DbAct row
insertRecord name newValues input = require (Text.pack (symbolVal name)) $
  optionalRow (manipulation $ insertInto (relation name) newValues OnConflictDoRaise (Returning Star)) input

updateRecord
  :: (Record name tbl row fields, GenericParams DB params input xs, Updatable tbl updates)
  => Alias name
  -> NP (Aliased (Optional (Expression 'Ungrouped '[] '[] DB params (Source name tbl)))) updates
  -> Condition 'Ungrouped '[] '[] DB params (Source name tbl)
  -> input -> DbAct row
updateRecord name changes condition input = require (Text.pack (symbolVal name)) $
  optionalRow (manipulation $ update (relation name) changes NoUsing condition (Returning Star)) input
