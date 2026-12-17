{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Supplies.View where

import           App.Router.Screen.Operations.Shared.Receive
import           App.Router.Screen.Operations.Shared.Receive.Props      (ReceiveProps (ReceiveProps))
import           App.Router.Screen.Operations.Warehouse.Supplies.Action
import           App.Router.Screen.Operations.Warehouse.Supplies.Model
import           App.Router.Screen.Shared.Doc                           (itemName)
import           App.Router.Screen.Table                                (listing)
import           App.Type
import           App.Utility

import           Control.Lens                                           ((^.))

import           Data.Text                                              (Text)
import qualified Data.Text                                              as T

import           Miso.String                                            (ms)
import           Miso.Types                                             (mountWithProps_, vprops)

import           Protocol
import           Protocol.Warehouse


viewSupplies :: SuppliesModel -> V Page SuppliesModel SuppliesAct
viewSupplies model = vprops $ \page -> remote Load (model ^. supplies) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "Нет ожидаемых поставок"
    []
    False
    ["Закупка", "Поставщик", "Ожидается", "Компонент", "Заказано", "Принято", "Осталось", ""]
    (map (supplyRow page) rows)

supplyRow :: Page -> Supply -> (Text, Text, Bool, [V p m a])
supplyRow page item =
  ( T.unwords [number, sSupplierName item, itemName part]
  , ""
  , False
  , [ if has (user page) SalesProc
        then link ("/purchases/" <> number) ("№" <> number)
        else txt number
    , txt (sSupplierName item)
    , txt (day (sExpectedOn item))
    , txt (itemName part)
    , txt (decimal (sOrderedQty item))
    , txt (decimal (sReceivedQty item))
    , txt (decimal (sRemainingQty item))
    , mountWithProps_ (ms key) props receive
    ]
  )
  where
    part = sComponent item
    number = str (sPurchaseNumber item)
    key = "receive" <> number <> "-" <> encodeParam (iSku part)
    props = ReceiveProps (sPurchaseNumber item) part (sRemainingQty item)
