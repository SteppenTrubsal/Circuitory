{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Check.CheckQueue.View where

import           App.Router.Screen.Operations.Check.CheckQueue.Action
import           App.Router.Screen.Operations.Check.CheckQueue.Model
import           App.Router.Screen.Shared
import           App.Router.Screen.Table                              (listing)
import           App.Type
import           App.Utility

import           Control.Lens                                         ((^.))

import           Data.List                                            (sortOn)
import           Data.Text                                            (Text)
import qualified Data.Text                                            as T

import           Miso.Types                                           (vprops)

import           Protocol.Production


viewCheckQueue :: CheckQueueModel -> V Page CheckQueueModel CheckQueueAct
viewCheckQueue model = vprops $ \page -> remote Load (model ^. queuedChecks) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "Нет заданий к проверке"
    [("", "Все"), ("job", "Первичные"), ("rework", "Повторные")]
    False
    ["Основание", "Партия", "Заказ", "Модель", "Сборщик", "Количество", "Цикл", "Срок", "Состояние"]
    (map queueRow (sortOn qcDueOn (filter (matches page) rows)))

matches :: Page -> QueuedCheck -> Bool
matches page item =
  matching page "orderNumber" (qcOrderNumber item) &&
  matching page "jobNumber" (csJobNum (qcSource item))

queueRow :: QueuedCheck -> (Text, Text, Bool, [V p m a])
queueRow item =
  ( T.unwords [str (qcOrderNumber item), str (csJobNum source), device (qcModel item), qcAssigneeName item]
  , checkKind source
  , False
  , [ link ("/quality/" <> checkPath source) (kindName (checkKind source) <> " №" <> checkNumber source)
    , txt (str (csJobNum source))
    , orderLink (qcOrderNumber item)
    , txt (device (qcModel item))
    , txt (qcAssigneeName item)
    , quantity (qcCheckedQty item)
    , quantity (qcCycleNo item)
    , txt (day (qcDueOn item))
    , maybe (hint "К проверке") alert (qcPauseReason item)
    ]
  )
  where
    source = qcSource item
