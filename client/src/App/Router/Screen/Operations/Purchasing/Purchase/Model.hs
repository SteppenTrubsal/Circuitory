{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Purchasing.Purchase.Model where

import           App.Type

import           Control.Lens      (makeLenses)

import           Protocol.Purchase (Purchase)


newtype PurchaseModel = PurchaseModel
  { _purchase :: Remote Purchase
  }
  deriving (Eq)
makeLenses ''PurchaseModel

initPurchaseModel :: PurchaseModel
initPurchaseModel = PurchaseModel Loading
