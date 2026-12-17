{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Production.Jobs.View where

import           App.Router.Screen.Operations.Production.Jobs.Action
import           App.Router.Screen.Operations.Production.Jobs.Model
import           App.Router.Screen.Table                             (listing, openOptions)
import           App.Type
import           App.Utility

import           Control.Lens                                        ((^.))

import           Data.Maybe                                          (fromMaybe)
import           Data.Text                                           (Text)
import qualified Data.Text                                           as T

import           Protocol
import           Protocol.Production


viewJobs :: JobsModel -> V Page JobsModel JobsAct
viewJobs model = remote Load (model ^. jobs) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "Нет заданий"
    (openOptions ["planned", "assembling", "quality", "paused", "completed"])
    False
    ["Партия", "Заказ", "Модель", "Версия", "Сборщик", "План / факт", "Статус", "Следующий шаг"]
    (map jobRow rows)

jobRow :: JobSummary -> (Text, Text, Bool, [V p m a])
jobRow item =
  ( T.unwords [str (jsNumber item), str (jsOrderNumber item), device (jsModel item), jsAssigneeName item]
  , wireCode (jsStatus item)
  , False
  , [ jobLink (jsNumber item)
    , orderLink (jsOrderNumber item)
    , txt (device (jsModel item))
    , quantity (jsVersionNo item)
    , txt (jsAssigneeName item)
    , txt (str (jsPlannedQty item) <> " / " <> str (jsProducedQty item))
    , status (jsStatus item)
    , maybe (txt (fromMaybe "-" (jsNextStep item))) alert (jsPauseReason item)
    ]
  )
