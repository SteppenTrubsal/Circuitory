{-# LANGUAGE ConstraintKinds #-}
module Baza.Class where

import           Config

import           Network.Wai

class HasConfig env where
  getConf :: env -> Config

class HasHttp env where
  getApp :: env -> Application

type HasBaza env m = (HasConfig env)
