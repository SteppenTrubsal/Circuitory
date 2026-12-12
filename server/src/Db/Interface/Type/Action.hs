{-# LANGUAGE RankNTypes       #-}
{-# LANGUAGE FlexibleContexts #-}
{-# LANGUAGE TypeFamilies     #-}
{-# LANGUAGE InstanceSigs     #-}
module Db.Interface.Type.Action where

import           Db.Types

import           Squeal.PostgreSQL.Session.Transaction


newtype DbAct a
  = DbAct { unDb :: Transaction DB a }

instance Functor DbAct where
  fmap :: (a -> b) -> DbAct a -> DbAct b
  fmap f (DbAct action) =
    DbAct (fmap f action)

instance Applicative DbAct where
  pure :: a -> DbAct a
  pure val = DbAct (pure val)

  (<*>) :: DbAct (a -> b) -> DbAct a -> DbAct b
  DbAct f <*> DbAct x
    = DbAct (f <*> x)

instance Monad DbAct where
  (>>=) :: DbAct a -> (a -> DbAct b) -> DbAct b
  (DbAct act) >>= next =
    DbAct $ act >>= (unDb . next)
