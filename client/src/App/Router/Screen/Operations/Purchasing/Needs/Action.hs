module App.Router.Screen.Operations.Purchasing.Needs.Action where

import           App.Type

import           Protocol.Purchase (Needs)


data NeedsAct
  = Load
  | Received (Result Needs)
