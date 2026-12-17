{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Shipping.View where

import           App.Router.Screen.Operations.Shared.Shipment
import           App.Router.Screen.Operations.Shared.Shipment.Props     (ShipmentProps (ShipmentProps))
import           App.Router.Screen.Operations.Warehouse.Shipping.Action
import           App.Router.Screen.Operations.Warehouse.Shipping.Model
import           App.Router.Screen.Table                                (listing)
import           App.Type
import           App.Utility

import           Control.Lens                                           ((^.))

import           Data.Text                                              (Text)
import qualified Data.Text                                              as T

import           Miso.String                                            (ms)
import           Miso.Types                                             (mountWithProps_)

import           Protocol                                               (Device (..))
import           Protocol.Sales                                         (ShippingLine (..))
import           Protocol.Warehouse


viewShipping :: ShippingModel -> V Page ShippingModel ShippingAct
viewShipping model = remote Load (model ^. shipments) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "Нет изделий для отгрузки"
    []
    False
    ["Заказ", "Клиент", "Срок", "Модель", "Заказано", "Отгружено", "На складе", ""]
    (map shippingRow rows)

shippingRow :: Shipment -> (Text, Text, Bool, [V p m a])
shippingRow item =
  ( T.unwords [str number, sClientName item, device (slModel line)]
  , ""
  , False
  , [ orderLink number
    , txt (sClientName item)
    , txt (day (sDueOn item))
    , txt (device (slModel line))
    , quantity (slOrderedQty line)
    , quantity (slShippedQty line)
    , quantity (slOnHandQty line)
    , maybe ship alert (sPauseReason item)
    ]
  )
  where
    number = sOrderNumber item
    line = sLine item
    key = "ship" <> str number <> "-" <> encodeParam (dCode (slModel line))
    ship = mountWithProps_ (ms key) (ShipmentProps number line) shipment
