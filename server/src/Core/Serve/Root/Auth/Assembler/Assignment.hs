module Core.Serve.Root.Auth.Assembler.Assignment where

import           Core.Api.Root.Auth.Assembler.Assignment
import           Core.App.Root.Auth.Assembler.Assignment

import           Servant.API
import           Servant.Server

serveAssignment :: ServerT (NamedRoutes AssignmentApi) AppAssignment
serveAssignment = AssignmentApi emptyServer
