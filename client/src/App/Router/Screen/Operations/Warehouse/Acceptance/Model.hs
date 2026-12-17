{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Warehouse.Acceptance.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Warehouse           (Acceptance)


data AcceptanceModel = AcceptanceModel
  { _filters            :: Filters
  , _pendingAcceptances :: Remote [Acceptance]
  }
  deriving (Eq)
makeLenses ''AcceptanceModel

initAcceptanceModel :: AcceptanceModel
initAcceptanceModel = AcceptanceModel initial Loading
