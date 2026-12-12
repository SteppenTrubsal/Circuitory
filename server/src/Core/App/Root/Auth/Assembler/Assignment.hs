module Core.App.Root.Auth.Assembler.Assignment where

import           Core.App.Core
import           Core.App.Root.Auth.Assembler

import           Monad

data AssignmentEnv = AssignmentEnv
  { assembler :: AssemblerEnv
  }

instance HasApp AssignmentEnv where
  appEnv = appEnv . assembler

type AppAssignment = App AssignmentEnv
