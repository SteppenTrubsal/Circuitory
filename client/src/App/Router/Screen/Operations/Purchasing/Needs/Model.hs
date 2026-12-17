{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Purchasing.Needs.Model where

import           App.Type

import           Control.Lens      (makeLenses)

import           Protocol.Purchase (Needs)


newtype NeedsModel
  = NeedsModel { _needs :: Remote Needs }
  deriving (Eq)
makeLenses ''NeedsModel

initNeedsModel :: NeedsModel
initNeedsModel = NeedsModel Loading
