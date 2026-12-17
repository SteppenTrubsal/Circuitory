module App.Router.Screen.Operations.Sales.Order.SaleTerms.Action where

import           App.Type

import           Protocol.Sales (SaleTerms)


data SaleTermsAct
  = Load
  | Received (Result SaleTerms)
