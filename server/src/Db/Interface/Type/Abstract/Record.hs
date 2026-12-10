{-# LANGUAGE DataKinds        #-}
{-# LANGUAGE ConstraintKinds  #-}
{-# LANGUAGE FlexibleContexts #-}
{-# LANGUAGE TypeFamilies     #-}
module Db.Interface.Type.Abstract.Record where

import           Db.Types

import           Generics.SOP

import           Squeal.PostgreSQL.Session.Decode
import           Squeal.PostgreSQL.Type.Alias
import           Squeal.PostgreSQL.Type.Schema


-- Таблица с произвольным первичным ключом (не обязательно "id").
type Record name tbl row fields =
  ( Has name Electronics ('Table tbl)
  , SListI (TableToRow tbl)
  , GenericRow (TableToRow tbl) row fields
  )
