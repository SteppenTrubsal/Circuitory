{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Production.Reworks.View where

import           App.Router.Screen.Operations.Production.Reworks.Action
import           App.Router.Screen.Operations.Production.Reworks.Model
import           App.Router.Screen.Table                                (listing, options)
import           App.Type
import           App.Utility

import           Control.Lens                                           ((^.))

import           Data.List                                              (sortOn)
import           Data.Maybe                                             (isJust)
import           Data.Text                                              (Text)
import qualified Data.Text                                              as T

import           Miso.Types                                             (vfrag)

import           Protocol
import           Protocol.Production


viewReworks :: ReworksModel -> V Page ReworksModel ReworksAct
viewReworks model = remote Load (model ^. reworks) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "Нет доработок"
    (options ["pending", "assigned", "in_progress", "awaiting_check", "completed"])
    False
    ["Партия", "Проверка", "Цикл", "Модель", "Дефект", "Количество", "Сборщик", "Статус"]
    (map reworkRow (sortOn (isJust . rsAssignment) rows))

reworkRow :: ReworkSummary -> (Text, Text, Bool, [V p m a])
reworkRow item =
  ( T.unwords [str (rsJobNumber item), device (rsModel item), rsDefectNote item, maybe "" raAssigneeName assignment]
  , maybe "pending" (wireCode . raStatus) assignment
  , False
  , [ jobLink (rsJobNumber item)
    , link ("/production/jobs/" <> str (rsJobNumber item) <> "?check=" <> number) ("№" <> number)
    , quantity (rsCycleNo item)
    , txt (device (rsModel item))
    , txt (rsDefectNote item)
    , quantity (rsQuantity item)
    , txt (maybe "-" raAssigneeName assignment)
    , vfrag [maybe (hint "Назначить") (status . raStatus) assignment, pause (rsPauseReason item)]
    ]
  )
  where
    assignment = rsAssignment item
    number = str (rsSourceCheckNumber item)
