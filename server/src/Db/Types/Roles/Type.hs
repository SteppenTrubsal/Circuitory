{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.Roles.Type where

import           Data.Text       (Text)

import           Db.Types.Common

import           GHC.Generics

import qualified Generics.SOP    as SOP


data Role = Role
  { id   :: Id Role
  , code :: Text
  , name :: Text
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
