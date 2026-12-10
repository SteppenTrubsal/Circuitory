module Core.Auth.Type.User where

import           Core.Auth.Type.Role.Code

import           Data.Set                 (Set)
import           Data.Text                (Text)

import           Db.Types.Common
import           Db.Types.Employees


data User = User
  { userId   :: Id Employee
  , fullName :: Text
  , roles    :: Set RoleCode
  }
