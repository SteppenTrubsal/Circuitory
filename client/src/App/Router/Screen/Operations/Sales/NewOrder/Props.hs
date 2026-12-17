{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Sales.NewOrder.Props where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Shared.QuickContact.Props (QuickContactProps (Client), directoryUrl)
import           App.Router.Screen.Shared.Doc
import           App.Type                                               (Result)
import           App.Utility

import           Data.Text                                              (Text)

import           Protocol
import           Protocol.Catalog                                       (ModelChoice (..))
import           Protocol.Sales


type NewOrderProps = ()

formSpec :: NewOrderProps -> Form
formSpec () = document "Создать заказ" "/orders/" loadFields formReq

loadFields :: IO (Result Layout)
loadFields = do
  clients <- contactOptions (directoryUrl Client)
  models <- choices "/auth/sales/model" modelChoice
  pure $ do
    contact <- directoryField "client" "Клиент" clients
    position <- directoryField "model" "Модель" models
    pure $ Layout
      [ contact, Entry "date" "Срок заказа" "date" True ]
      [ position
      , Entry "qty" "Количество, шт." "number" True
      , Entry "price" "Цена за штуку" "price" True
      ]

modelChoice :: ModelChoice -> (Text, Text)
modelChoice (ModelChoice code name released) =
  (code, device (Device code name) <> if released then "" else " (нет утверждённого состава)")

formReq :: Draft -> Either Text Request
formReq (Draft values rows) = do
  partner <- selectedValue values "client"
  date <- calendarDay values "date"
  items <- documentRows rows >>= traverse orderItem
  pure $ post "/auth/sales/order" (NewOrder partner date items)

orderItem :: Values -> Either Text OrderItem
orderItem row = OrderItem
  <$> selectedValue row "model"
  <*> integerField row "qty"
  <*> priceField row "price"
