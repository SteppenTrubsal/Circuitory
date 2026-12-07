module Core.App.Root.Auth.Assembler where

import           Core.App.Root.Auth

import           Monad

data AssemblerEnv = AssemblerEnv
  { auth :: AuthEnv
  }

type AppAssembler = App AssemblerEnv
