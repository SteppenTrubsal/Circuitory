{-# LANGUAGE ConstraintKinds #-}
module Core.Class where

import           Config

import           Network.Wai

type HasApp m = (HasConfig m, HasApplication m)

class Monad m => HasConfig m where
  getConfig :: m Config

class (Monad m, HasConfig m) => HasApplication m where
  getApplication :: m Application
