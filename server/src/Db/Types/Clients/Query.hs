{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE OverloadedLabels   #-}
{-# LANGUAGE TypeApplications   #-}
{-# LANGUAGE DataKinds          #-}
module Db.Types.Clients.Query where

import           Data.Text             (Text)

import           Db.Interface.Type
import           Db.Types.Clients.Type (Client)
import           Db.Types.Common
import           Db.Utility

import           Squeal.PostgreSQL

data ContactDetails = ContactDetails
  { name  :: Text
  , phone :: Text
  , email :: Maybe Text
  }
  deriving stock (Eq, Show)


listClients :: DbAct [Client]
listClients = readTable #clients id ()

getClient :: Id Client -> DbAct (Maybe Client)
getClient = findById #clients

createClient :: ContactDetails -> DbAct Client
createClient details = insertRow #clients
  (Values_ (Default `as` #id
    :* Set (param @1) `as` #name
    :* Set (param @2) `as` #phone
    :* Set (param @3) `as` #email))
  (name details, phone details, email details)

updateClient :: Id Client -> ContactDetails -> DbAct Client
updateClient key details = updateRow #clients
  (Set (param @2) `as` #name
    :* Set (param @3) `as` #phone
    :* Set (param @4) `as` #email)
  (#id .== param @1) (key, name details, phone details, email details)
