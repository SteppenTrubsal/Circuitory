module App.Router.Screen.Operations.Sales.NewOrder.Action where

import           App.Router.Screen.Editor (Edit)

import           Miso.String              (MisoString)


data NewOrderAct
  = NewOrderAct Edit
  | Added MisoString
  | NothingAdded
