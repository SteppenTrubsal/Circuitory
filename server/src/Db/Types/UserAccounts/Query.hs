{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE OverloadedLabels   #-}
{-# LANGUAGE TypeApplications   #-}
{-# LANGUAGE DataKinds          #-}
module Db.Types.UserAccounts.Query where

import           Data.ByteString            (ByteString)
import           Data.Text                  (Text)

import           Db.Interface.Actions
import           Db.Interface.Type
import           Db.Types.Common
import           Db.Types.Employees.Type    (Employee)
import           Db.Types.UserAccounts.Type (UserAccount)
import           Db.Utility

import           Squeal.PostgreSQL


-- Пароль в базу не передаётся: только соль и хеш Argon2id (32 байта).
data AccountDetails = AccountDetails
  { username      :: Text
  , password_salt :: ByteString
  , password_hash :: ByteString
  }
  deriving stock (Eq, Show)

findAccount :: Text -> DbAct (Maybe UserAccount)
findAccount login = optionalRow statement (Only login)
  where
    statement = query $ select Star $
      where_ (#username .== param @1) $ from (table (relation #user_accounts))

getAccount :: Id Employee -> DbAct (Maybe UserAccount)
getAccount employee = optionalRow statement (Only employee)
  where
    statement = query $ select Star $
      where_ (#employee_id .== param @1) $ from (table (relation #user_accounts))

createAccount :: Id Employee -> AccountDetails -> DbAct UserAccount
createAccount employee details = insertRecord #user_accounts
  (Values_ (Set (param @1) `as` #employee_id
    :* Set (param @2) `as` #username
    :* Set (param @3) `as` #password_salt
    :* Set (param @4) `as` #password_hash
    :* Default `as` #enabled))
  (employee, username details, password_salt details, password_hash details)

changePassword :: Id Employee -> ByteString -> ByteString -> DbAct UserAccount
changePassword employee salt digest = updateRecord #user_accounts
  (Set (param @2) `as` #password_salt
    :* Set (param @3) `as` #password_hash)
  (#employee_id .== param @1) (employee, salt, digest)

setAccountEnabled :: Id Employee -> Bool -> DbAct UserAccount
setAccountEnabled employee enabled = updateRecord #user_accounts
  (Set (param @2) `as` #enabled) (#employee_id .== param @1) (employee, enabled)
