module App.Router.Screen.Operations.Purchasing.Purchase.Action where

import           App.Type

import           Protocol.Purchase (Purchase)


data PurchaseAct
  = Load
  | Received (Result Purchase)
