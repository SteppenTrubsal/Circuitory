{-# LANGUAGE DerivingStrategies #-}
module Db.Interface.Error where

import           Control.Exception

import           Data.Text         (Text)

data DbError
  = RowUnavailable Text
  | InvalidOperation Text
  | InvalidInput Text
  deriving stock (Show, Eq)
instance Exception DbError
