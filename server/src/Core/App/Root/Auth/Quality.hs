{-# LANGUAGE DataKinds #-}
module Core.App.Root.Auth.Quality where

import           Core.App.Core
import           Core.App.Root.Auth
import           Core.Auth.Grant
import           Core.Auth.Type

import           Monad

data QualityEnv = QualityEnv
  { auth    :: AuthEnv
  , granted :: Grant 'Quality
  }

instance HasApp QualityEnv where
  appEnv = appEnv . auth

type AppQuality = App QualityEnv
