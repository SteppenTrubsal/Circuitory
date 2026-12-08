{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Interface.Type.Abstract.Source where

import           Squeal.PostgreSQL.Type.Alias
import           Squeal.PostgreSQL.Type.Schema

type Source name tbl =
  '[name ::: TableToRow tbl]
