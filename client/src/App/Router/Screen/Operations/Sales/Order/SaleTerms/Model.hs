{-# LANGUAGE TemplateHaskell #-}
module App.Router.Screen.Operations.Sales.Order.SaleTerms.Model where

import           App.Type

import           Control.Lens   (makeLenses)

import           Protocol.Sales (SaleTerms)


newtype SaleTermsModel = SaleTermsModel
  { _terms :: Remote SaleTerms
  }
  deriving (Eq)
makeLenses ''SaleTermsModel

initSaleTermsModel :: SaleTermsModel
initSaleTermsModel = SaleTermsModel Loading
