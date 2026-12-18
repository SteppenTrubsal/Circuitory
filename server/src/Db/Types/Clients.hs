module Db.Types.Clients
  ( Client (..)
  , ClientTable
  , ContactDetails (ContactDetails)
  , listClients
  , getClient
  , createClient
  , updateClient
  ) where

import           Db.Types.Clients.Query
import           Db.Types.Clients.Scheme
import           Db.Types.Clients.Type
