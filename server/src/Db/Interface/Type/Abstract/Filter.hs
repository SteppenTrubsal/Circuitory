{-# LANGUAGE DataKinds #-}
module Db.Interface.Type.Abstract.Filter where

import           Db.Interface.Type.Abstract.Source
import           Db.Types

import           Squeal.PostgreSQL.Query.Table
import           Squeal.PostgreSQL.Type.Alias

type Filter name tbl params =
  TableExpression 'Ungrouped '[] '[] DB params (Source name tbl)
