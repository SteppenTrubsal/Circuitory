{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Purchasing.Purchases.Model where

import           App.Router.Screen.Table.Type
import           App.Type

import           Control.Lens                 (makeLenses)

import           Protocol.Purchase            (PurchaseSummary)


data PurchasesModel = PurchasesModel
  { _filters   :: Filters
  , _purchases :: Remote [PurchaseSummary]
  }
  deriving (Eq)
makeLenses ''PurchasesModel

initPurchasesModel :: PurchasesModel
initPurchasesModel = PurchasesModel initial Loading
