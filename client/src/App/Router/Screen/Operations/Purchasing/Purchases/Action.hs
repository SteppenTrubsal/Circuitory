module App.Router.Screen.Operations.Purchasing.Purchases.Action where

import           App.Router.Screen.Table.Type (FilterAction)
import           App.Type

import           Protocol.Purchase            (PurchaseSummary)


data PurchasesAct
  = Init
  | Load
  | Received (Result [PurchaseSummary])
  | Filter FilterAction
