{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Purchasing.Purchase.CancelPurchase.Props where

import           App.Router.Screen.Editor
import           App.Utility

import           Protocol                 (DocumentNumber)


type CancelPurchaseProps = DocumentNumber

formSpec :: CancelPurchaseProps -> Form
formSpec number =
  simple "Отменить закупку" []
    [ Fixed "Документ" ("№" <> str number) ]
    (const (Request "POST" path Nothing))
  where
    path = "/auth/sales/purchase/" <> str number <> "/cancel"
