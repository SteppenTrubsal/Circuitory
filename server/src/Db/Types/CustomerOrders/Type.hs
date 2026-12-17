{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.CustomerOrders.Type where

import           Data.Text               (Text)
import           Data.Time               (Day)

import           Db.Types.Common
import           Db.Types.Enums          (OrderStatus)
import           Db.Types.Clients.Type   (Client)
import           Db.Types.Employees.Type (Employee)

import           GHC.Generics

import qualified Generics.SOP            as SOP


data CustomerOrder = CustomerOrder
  { id           :: Id CustomerOrder
  , client_id    :: Id Client
  , manager_id   :: Id Employee
  , created_on   :: Day
  , due_on       :: Day
  , status       :: OrderStatus
  , pause_reason :: Maybe Text
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
