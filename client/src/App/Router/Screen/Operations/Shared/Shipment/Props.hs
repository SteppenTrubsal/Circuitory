{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Shared.Shipment.Props where

import           App.Router.Screen.Editor
import           App.Utility

import           Data.Text                (Text)

import           Protocol
import           Protocol.Sales           (ShippingLine (..))
import           Protocol.Warehouse       (Dispatch (..))


data ShipmentProps = ShipmentProps
  { orderNumber  :: DocumentNumber
  , shippingLine :: ShippingLine
  }
  deriving (Eq)

formSpec :: ShipmentProps -> Form
formSpec (ShipmentProps number line) =
  checked "Отгрузить" []
    [ Fixed "Модель" (device (slModel line))
    , Fixed "На складе" (str (slOnHandQty line))
    , Fixed "Заказано" (str (slOrderedQty line))
    , Fixed "Уже отгружено" (str (slShippedQty line))
    , Entry "qty" "Количество, шт." "number" True
    ]
    (formReq number (slModel line))

formReq :: DocumentNumber -> Device -> Values -> Either Text Request
formReq number model values = do
  qty <- integerField values "qty"
  pure $ post path (Dispatch (dCode model) qty)
  where
    path = "/auth/warehouse/order/" <> str number <> "/ship"
