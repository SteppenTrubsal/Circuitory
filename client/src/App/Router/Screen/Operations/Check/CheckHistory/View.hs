{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Check.CheckHistory.View where

import           App.Router.Screen.Operations.Check.CheckHistory.Action
import           App.Router.Screen.Operations.Check.CheckHistory.Model
import           App.Router.Screen.Shared.Doc                           (matching)
import           App.Router.Screen.Table                                (listing)
import           App.Type
import           App.Utility

import           Control.Lens                                           ((^.))

import           Data.Text                                              (Text)
import qualified Data.Text                                              as T

import           Miso.Types                                             (vprops)

import           Protocol.Production


viewCheckHistory :: CheckHistoryModel -> V Page CheckHistoryModel CheckHistoryAct
viewCheckHistory model = vprops $ \page -> remote Load (model ^. checks) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "Проверок пока нет"
    []
    False
    ["Проверка", "Дата", "Контролёр", "Заказ", "Партия", "Цикл", "Годно", "Доработка", "Списано"]
    (map historyRow (filter (matches page) rows))

matches :: Page -> CheckHistoryEntry -> Bool
matches page item =
  matching page "orderNumber" (cheOrderNumber item) &&
  matching page "jobNumber" (cheJobNumber item)

historyRow :: CheckHistoryEntry -> (Text, Text, Bool, [V p m a])
historyRow item =
  ( T.unwords [str (cheOrderNumber item), str (cheJobNumber item), number, cheInspectorName item]
  , ""
  , False
  , [ link ("/quality/checks/" <> number) ("№" <> number)
    , txt (moment (cheCheckedAt item))
    , txt (cheInspectorName item)
    , orderLink (cheOrderNumber item)
    , txt (str (cheJobNumber item))
    , quantity (cheCycleNo item)
    , quantity (cheGoodQty item)
    , quantity (cheReworkQty item)
    , quantity (cheScrapQty item)
    ]
  )
  where
    number = str (cheNumber item)
