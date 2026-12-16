{-# LANGUAGE TemplateHaskell   #-}
{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Admin.Staff.Employee.EmployeeRoles.Props where

import           App.Router.Screen.Editor
import           App.Utility

import           Control.Lens

import qualified Data.Map                 as M
import           Data.Set                 (Set)
import qualified Data.Set                 as S
import           Data.Text                (Text)

import           Protocol
import           Protocol.Employee


data EmplRolesProps = EmplRolesProps
  { _handle :: Text
  , _roles  :: Set Role
  }
  deriving (Eq)
makeLenses ''EmplRolesProps

formSpec :: EmplRolesProps -> Form
formSpec (EmplRolesProps key codes) =
  Form
    "Изменить роли"
    (draftOf [(wireCode role,"true") | role <- S.toList codes])
    load
    send
    refreshPage
    False
  where
    load = do
      options <- choices "/auth/admin/role" (\(RoleChoice role name) -> (wireCode role,name))
      pure $ (\rs -> Layout [Toggle k name | (k,name) <- rs] []) <$> options

    send (Draft v _) = Right $ payload "PUT" ("/auth/admin/employee/" <> encodeParam key <> "/roles")
      (Roles (S.fromList [role | (k,"true") <- M.toList v, Just role <- [parseCode k]]))
