{-# LANGUAGE DerivingStrategies         #-}
{-# LANGUAGE GeneralizedNewtypeDeriving #-}
{-# LANGUAGE TypeOperators              #-}
{-# LANGUAGE DataKinds                  #-}
module Db.Types.Common where

import           Data.Int

import           Squeal.PostgreSQL.Session.Decode
import           Squeal.PostgreSQL.Session.Encode
import           Squeal.PostgreSQL.Type.PG
import           Squeal.PostgreSQL.Type.Schema

newtype Id entity
  = Id { unId :: Int64 }
  deriving stock (Eq, Ord, Show)
  deriving newtype (IsPG, ToPG db)

instance FromPG (Id entity) where
  fromPG = Id <$> fromPG

type Required ty = 'NoDef :=> 'NotNull ty
type Nullable ty = 'NoDef :=> 'Null ty
type Defaulted ty = 'Def :=> 'NotNull ty
type Ref column target = 'ForeignKey '[column] "electronics" target '["id"]
type Refs columns target targets = 'ForeignKey columns "electronics" target targets
