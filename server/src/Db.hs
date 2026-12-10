{-# LANGUAGE RankNTypes        #-}
{-# LANGUAGE FlexibleContexts  #-}
{-# LANGUAGE MonoLocalBinds    #-}
{-# LANGUAGE OverloadedStrings #-}
module Db(DbPool, DbAct, runDb) where

import           Db.Interface
import           Db.Types

import           Squeal.PostgreSQL

runDb :: DbPool -> DbAct a -> IO a
runDb pool act = usingConnectionPool pool $ transactionallyRetry_ (bdTransaction act)

bdTransaction :: DbAct a -> Transaction DB a
bdTransaction (DbAct action) = do
  manipulate_ (UnsafeManipulation "SET LOCAL search_path TO electronics, pg_catalog")
  action
