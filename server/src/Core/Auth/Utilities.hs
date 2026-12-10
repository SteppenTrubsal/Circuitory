module Core.Auth.Utilities
  ( newSalt, newToken, dummySalt, dummyHash
  , verifyPassword
  , authStore, hashPassword
  ) where

import           Control.Lens
import           Control.Monad.Reader

import           Core.App.Core
import           Core.Auth.Type
import           Core.Auth.Utilities.New
import           Core.Auth.Utilities.Password

import           Monad


authStore :: HasApp env => App env AuthStore
authStore = asks (view store . appEnv)
