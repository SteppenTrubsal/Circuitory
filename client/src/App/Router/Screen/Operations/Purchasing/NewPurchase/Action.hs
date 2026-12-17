module App.Router.Screen.Operations.Purchasing.NewPurchase.Action where

import           App.Router.Screen.Editor (Edit)

import           Miso.String              (MisoString)


data NewPurchaseAct
  = NewPurchaseAct Edit
  | Added MisoString
  | NothingAdded
