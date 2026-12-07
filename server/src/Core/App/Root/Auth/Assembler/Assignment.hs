module Core.App.Root.Auth.Assembler.Assignment where

import           Core.App.Root.Auth.Assembler

import           Monad

data AssignmentEnv = AssignmentEnv
  { assembler :: AssemblerEnv
  }

type AppAssignment = App AssignmentEnv
