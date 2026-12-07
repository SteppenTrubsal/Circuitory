{-# LANGUAGE TypeApplications #-}
module Core.Serve.Root.Auth.Assembler where

import           Core.Api.Root.Auth.Assembler
import           Core.Api.Root.Auth.Assembler.Assignment
import           Core.App.Root.Auth.Assembler
import           Core.App.Root.Auth.Assembler.Assignment
import           Core.Serve.Root.Auth.Assembler.Assignment
import           Core.Union

import           Data.Proxy

import           Servant.API
import           Servant.Server


serveAssembler :: ServerT (NamedRoutes AssemblerApi) AppAssembler
serveAssembler = AssemblerApi
  { assignment = mount (Proxy @(NamedRoutes AssignmentApi)) AssignmentEnv serveAssignment
  }
