{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.Order.PauseOrder.Props where

import           App.Router.Screen.Editor
import           App.Utility

import           Protocol                 (DocumentNumber)
import           Protocol.Sales           (Pause (..))


type PauseOrderProps = DocumentNumber

formSpec :: PauseOrderProps -> Form
formSpec number =
  simple "Приостановить заказ" []
    [ Entry "reason" "Почему приостановлена работа?" "text" True ]
    (\values -> post path (Pause (trim values "reason")))
  where
    path = "/auth/sales/order/" <> str number <> "/pause"
