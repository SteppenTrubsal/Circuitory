{-# LANGUAGE ConstraintKinds #-}
module App.Class where
import           Config

import           Http


type HasApp m = (HasConfig m, HasHttp m)
