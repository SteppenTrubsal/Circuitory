module App.Router.Screen.Operations.Purchasing.Purchase.Props where

import           Protocol (DocumentNumber)


data PurchaseProps = PurchaseProps
  { purchaseNumber :: DocumentNumber
  , canReceive     :: Bool
  }
  deriving (Eq)
