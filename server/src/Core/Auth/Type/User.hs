module Core.Auth.Type.User where

import           Data.Set           (Set)
import           Data.Text          (Text)

import           Db.Types.Common
import           Db.Types.Employees (Employee)

import           Protocol.Code      (Role)
import           Protocol.Session   (Me (..))


data User = User
  { userId   :: Id Employee
  , fullName :: Text
  , roles    :: Set Role
  }

toMe :: User -> Me
toMe u = Me (fullName u) (roles u)
