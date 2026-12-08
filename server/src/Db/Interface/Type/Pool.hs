module Db.Interface.Type.Pool where

import           Db.Types

import           Squeal.PostgreSQL.Session.Connection
import           Squeal.PostgreSQL.Session.Pool

type DbPool = Pool (K Connection DB)
