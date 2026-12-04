{-# LANGUAGE ConstraintKinds #-}
module Baza.Class where

import           Config

class HasConfig env where
  getConf :: env -> Config

type HasBaza env m = (HasConfig env)
