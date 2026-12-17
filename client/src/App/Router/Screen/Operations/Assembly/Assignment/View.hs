{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Assembly.Assignment.View where

import           App.Router.Screen.Operations.Assembly.Assignment.Action
import           App.Router.Screen.Operations.Assembly.Assignment.FinishRework
import           App.Router.Screen.Operations.Assembly.Assignment.FinishRework.Props (FinishReworkProps (FinishReworkProps))
import           App.Router.Screen.Operations.Assembly.Assignment.Model
import           App.Router.Screen.Operations.Assembly.Assignment.Output
import           App.Router.Screen.Operations.Assembly.Assignment.Output.Props       (OutputProps (OutputProps))
import           App.Router.Screen.Operations.Assembly.Assignment.StartWork
import           App.Router.Screen.Shared
import           App.Type
import           App.Utility

import           Control.Lens                                                        ((^.))

import           Data.Maybe                                                          (isJust)
import           Data.Text                                                           (Text)

import           Miso.Types                                                          (mountWithProps_, vfrag, vprops)

import           Protocol
import           Protocol.Production


viewAssignment :: AssignmentModel -> V WorkRoute AssignmentModel AssignmentAct
viewAssignment model = vprops $ \target -> remote Load (model ^. assignment) (assignmentCard target)

assignmentCard :: WorkRoute -> Assignment -> V p m a
assignmentCard target item = vfrag
  [ title (kindName kind <> " №" <> key) [badge, orderLink (aOrderNumber item)]
  , pause (aPauseReason item)
  , panel (device (aModel item))
      [ facts $
          [ ("Версия", str (aVersionNo item))
          , ("Срок", day (aDueOn item))
          , ("Количество", str (aQuantity item))
          ] ++ info
      , if isJust (aPauseReason item)
          then hint "Работы приостановлены"
          else maybe action hint (aBlockedReason item)
      ]
  , panel "Материалы" [materialTable (aMaterials item)]
  ]
  where
    (kind, key) = workRoute target
    (badge, info, action) = workDetails target (aQuantity item) (aDetails item)

workDetails :: WorkRoute -> Int -> WorkDetails -> (V p m a, [(Text, Text)], V p m a)
workDetails target _ (AssemblyDetails stage available) =
  ( status stage
  , [("Доступный выпуск", str available)]
  , case stage of
      Planned          -> mountWithProps_ "start" target startWork
      Assembling       -> mountWithProps_ "output" (OutputProps target available) output
      JobPaused        -> hint "Работы приостановлены"
      JobCompleted     -> hint "Работа завершена"
      OnQualityControl -> hint "Передано на проверку"
  )
workDetails target qty (RepairDetails stage source defect description) =
  ( status stage
  , [("Проверка", str source), ("Дефект", defect), ("Описание работ", description)]
  , case stage of
      Assigned        -> mountWithProps_ "start" target startWork
      InProgress      -> mountWithProps_ "finish" (FinishReworkProps target qty) finishRework
      ReworkCompleted -> hint "Работа завершена"
      AwaitingCheck   -> hint "Передано на повторную проверку"
  )
