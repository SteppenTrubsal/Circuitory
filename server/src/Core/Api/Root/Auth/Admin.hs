{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE TypeOperators #-}
module Core.Api.Root.Auth.Admin where

import           Data.Text         (Text)

import           GHC.Generics      (Generic)

import           Protocol
import           Protocol.Employee
import           Protocol.Session

import           Servant.API

data AdminApi mode = AdminApi
  { listEmployees :: mode :- "employee" :> Get '[JSON] [DirectoryEntry Employee]
  , addEmployee   :: mode :- "employee" :> ReqBody '[JSON] EmployeeInput :> PostCreated '[JSON] SavedEntry
  , getEmployee   :: mode :- "employee" :> Capture "entry" Text :> Get '[JSON] Employee
  , editEmployee  :: mode :- "employee" :> Capture "entry" Text :> ReqBody '[JSON] EmployeeInput :> PutNoContent
  , addAccount    :: mode :- "employee" :> Capture "entry" Text :> "account" :> ReqBody '[JSON] Credentials :> PostCreated '[JSON] SavedEntry
  , setAccess     :: mode :- "employee" :> Capture "entry" Text :> "account" :> ReqBody '[JSON] Access :> PutNoContent
  , replaceRoles  :: mode :- "employee" :> Capture "entry" Text :> "roles" :> ReqBody '[JSON] Roles :> PutNoContent
  , listRoles     :: mode :- "role" :> Get '[JSON] [RoleChoice]
  }
  deriving (Generic)
