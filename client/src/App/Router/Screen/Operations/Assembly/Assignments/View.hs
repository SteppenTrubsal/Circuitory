{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Assembly.Assignments.View where

import           App.Router.Screen.Operations.Assembly.Assignments.Action
import           App.Router.Screen.Operations.Assembly.Assignments.Model
import           App.Router.Screen.Shared
import           App.Router.Screen.Table                                  (listing)
import           App.Type
import           App.Utility

import           Control.Lens                                             ((^.))

import           Data.List                                                (sortOn)
import           Data.Text                                                (Text)
import qualified Data.Text                                                as T

import           Miso.Types                                               (vfrag, vprops)

import           Protocol
import           Protocol.Production


viewAssignments :: AssignmentsModel -> V Page AssignmentsModel AssignmentsAct
viewAssignments model = vprops $ \page -> remote Load (model ^. assignments) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "В этой группе нет заданий"
    [("", "Все"), ("job", "Сборка"), ("rework", "Доработка")]
    False
    ["Задание", "Заказ", "Модель", "Количество", "Срок", "Материалы готовы", "Статус"]
    (map assignmentRow (sortOn priority (filter (inGroup page) rows)))

inGroup :: Page -> AssignmentSummary -> Bool
inGroup page item =
  matching page "orderNumber" (asOrderNumber item) && workTab (asWork item) == selected
  where
    selected = case param page "tab" of
      "sent"      -> "sent"
      "completed" -> "completed"
      _           -> "active"

priority :: AssignmentSummary -> (Bool, Day)
priority item = (not (started (asWork item)), asDueOn item)
  where
    started (Assembly _ Assembling)   = True
    started (RepairWork _ InProgress) = True
    started _                         = False

assignmentRow :: AssignmentSummary -> (Text, Text, Bool, [V p m a])
assignmentRow item =
  ( T.unwords [workNumber work, str (asOrderNumber item), device (asModel item)]
  , workKind work
  , False
  , [ link ("/assignments/" <> workPath work) (workLabel work)
    , orderLink (asOrderNumber item)
    , txt (device (asModel item))
    , quantity (asQuantity item)
    , txt (day (asDueOn item))
    , txt (yesNo (asMaterialsReady item))
    , vfrag [workStatus work, pause (asPauseReason item)]
    ]
  )
  where
    work = asWork item
