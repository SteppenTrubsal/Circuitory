{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Acceptance.View where

import           App.Router.Screen.Operations.Warehouse.Acceptance.AcceptProducts
import           App.Router.Screen.Operations.Warehouse.Acceptance.Action
import           App.Router.Screen.Operations.Warehouse.Acceptance.Model
import           App.Router.Screen.Table                                          (listing)
import           App.Type
import           App.Utility

import           Control.Lens                                                     ((^.))

import           Data.Text                                                        (Text)
import qualified Data.Text                                                        as T

import           Miso.String                                                      (ms)
import           Miso.Types                                                       (mountWithProps_)

import           Protocol.Warehouse


viewAcceptance :: AcceptanceModel -> V Page AcceptanceModel AcceptanceAct
viewAcceptance model = remote Load (model ^. pendingAcceptances) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "Нет изделий к приёмке"
    []
    False
    ["Проверка", "Партия", "Цикл", "Заказ", "Модель", "Годно", ""]
    (map acceptanceRow rows)

acceptanceRow :: Acceptance -> (Text, Text, Bool, [V p m a])
acceptanceRow item =
  ( T.unwords [number, str (aJobNumber item), str (aOrderNumber item), device (aModel item)]
  , ""
  , False
  , [ txt number
    , txt (str (aJobNumber item))
    , quantity (aCycleNo item)
    , orderLink (aOrderNumber item)
    , txt (device (aModel item))
    , quantity (aGoodQty item)
    , maybe accept alert (aPauseReason item)
    ]
  )
  where
    number = str (aCheckNumber item)
    accept = mountWithProps_ (ms ("accept" <> number)) item acceptProducts
