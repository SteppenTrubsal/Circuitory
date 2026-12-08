{-# LANGUAGE OverloadedLabels   #-}
{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE TypeApplications   #-}
{-# LANGUAGE DataKinds          #-}
module Db.Types.Roles.Query where

import           Data.Text           (Text)

import           Db.Interface.Type
import           Db.Types.Common
import           Db.Types.Roles.Type (Role)
import           Db.Utility

import           Squeal.PostgreSQL


data RoleDetails = RoleDetails
  { code :: Text
  , name :: Text
  }
  deriving stock (Eq, Show)

listRoles :: DbAct [Role]
listRoles = readTable #roles id ()

getRole :: Id Role -> DbAct (Maybe Role)
getRole = findById #roles

createRole :: RoleDetails -> DbAct Role
createRole details = insertRow #roles
  (Values_ (Default `as` #id
    :* Set (param @1) `as` #code
    :* Set (param @2) `as` #name))
  (code details, name details)

updateRole :: Id Role -> RoleDetails -> DbAct Role
updateRole key details = updateRow #roles
  (Set (param @2) `as` #code
    :* Set (param @3) `as` #name)
  (#id .== param @1) (key, code details, name details)
