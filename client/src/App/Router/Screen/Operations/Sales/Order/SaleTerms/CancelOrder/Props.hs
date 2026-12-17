{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.Order.SaleTerms.CancelOrder.Props where

import           App.Router.Screen.Editor
import           App.Utility

import           Protocol                 (DocumentNumber)


type CancelOrderProps = DocumentNumber

formSpec :: CancelOrderProps -> Form
formSpec number =
  simple "Отменить заказ" []
    [ Fixed "Документ" ("№" <> str number) ]
    (const (Request "POST" path Nothing))
  where
    path = "/auth/sales/order/" <> str number <> "/cancel"
