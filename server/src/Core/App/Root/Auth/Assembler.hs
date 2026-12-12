{-# LANGUAGE DataKinds #-}
module Core.App.Root.Auth.Assembler where

import           Core.App.Core
import           Core.App.Root.Auth
import           Core.Auth.Grant
import           Core.Auth.Type

import           Monad

data AssemblerEnv = AssemblerEnv
  { auth    :: AuthEnv
  , granted :: Grant 'Assembler
  }

instance HasApp AssemblerEnv where
  appEnv = appEnv . auth

type AppAssembler = App AssemblerEnv
