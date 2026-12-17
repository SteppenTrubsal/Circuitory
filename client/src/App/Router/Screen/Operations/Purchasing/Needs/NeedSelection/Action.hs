module App.Router.Screen.Operations.Purchasing.Needs.NeedSelection.Action where

import           Data.Text (Text)

import           Protocol  (Quantity)


newtype NeedSelectionAct
  = Toggle (Text, Quantity)
