{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
{-# LANGUAGE StandaloneKindSignatures #-}
module Db.Types where

import           Squeal.PostgreSQL

type DB = '["electronics" ::: Electronics]

type Electronics :: SchemaType
type Electronics = '[]
