{-# LANGUAGE DataKinds        #-}
{-# LANGUAGE ConstraintKinds  #-}
{-# LANGUAGE FlexibleContexts #-}
{-# LANGUAGE TypeOperators    #-}
{-# LANGUAGE TypeFamilies     #-}
module Db.Interface.Type.Abstract.Entity where

import           Db.Types

import           Generics.SOP

import           Squeal.PostgreSQL.Session.Decode
import           Squeal.PostgreSQL.Type.Alias
import           Squeal.PostgreSQL.Type.Schema

type Entity name tbl row fields rest =
  ( Has name Electronics ('Table tbl)
  , TableToRow tbl ~ ("id" ::: 'NotNull 'PGint8 ':rest)
  , SListI rest
  , GenericRow (TableToRow tbl) row fields
  )
