{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.Order.ResumeOrder.Props where

import           App.Router.Screen.Editor
import           App.Utility

import           Protocol                 (DocumentNumber)


type ResumeOrderProps = DocumentNumber

formSpec :: ResumeOrderProps -> Form
formSpec number =
  simple "Возобновить заказ" []
    [ Fixed "Документ" ("№" <> str number) ]
    (const (Request "POST" path Nothing))
  where
    path = "/auth/leader/order/" <> str number <> "/resume"
