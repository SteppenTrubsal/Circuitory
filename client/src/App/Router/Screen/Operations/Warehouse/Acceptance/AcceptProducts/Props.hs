{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Acceptance.AcceptProducts.Props where

import           App.Router.Screen.Editor
import           App.Utility

import           Protocol.Warehouse       (Acceptance (..))


type AcceptProductsProps = Acceptance

formSpec :: AcceptProductsProps -> Form
formSpec target =
  simple ("Принять все " <> str (aGoodQty target) <> " шт.") []
    [ Fixed "Проверка" (str (aCheckNumber target))
    , Fixed "Модель" (device (aModel target))
    ]
    (const (Request "POST" path Nothing))
  where
    path = "/auth/warehouse/check/" <> str (aCheckNumber target) <> "/accept"
