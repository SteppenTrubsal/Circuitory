{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE DeriveAnyClass     #-}
module Db.Types.Units.Type where

import           Data.Text    (Text)

import           GHC.Generics

import qualified Generics.SOP as SOP


data Unit = Unit
  { code :: Text
  , name :: Text
  }
  deriving stock (Eq, Show, Generic)
  deriving anyclass (SOP.Generic, SOP.HasDatatypeInfo)
