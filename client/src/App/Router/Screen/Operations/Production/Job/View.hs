{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Production.Job.View where

import           App.Router.Screen.Operations.Production.Job.Action
import           App.Router.Screen.Operations.Production.Job.AssignRework
import           App.Router.Screen.Operations.Production.Job.CompleteJob
import           App.Router.Screen.Operations.Production.Job.Model
import           App.Router.Screen.Operations.Production.Job.PauseJob
import           App.Router.Screen.Operations.Production.Job.Props
import           App.Router.Screen.Operations.Production.Job.ResumeJob
import           App.Router.Screen.Shared
import           App.Type
import           App.Utility

import           Control.Lens                                             ((^.))

import           Data.Maybe                                               (isNothing)
import           Data.Text                                                (Text)

import           Miso.String                                              (ms)
import           Miso.Types                                               (mountWithProps_, vfrag, vprops)

import           Protocol
import           Protocol.Production


viewJob :: JobModel -> V JobProps JobModel JobAct
viewJob model = vprops $ \props -> remote Load (model ^. job) (jobCard props)

jobCard :: JobProps -> Job -> V p m a
jobCard props item = vfrag
  [ title ("Партия №" <> str number) $
      [status stage, orderLink (jhOrderNumber header)] ++
      [mountWithProps_ "pause" number pauseJob | running && elem stage [Planned, Assembling]] ++
      [mountWithProps_ "resume" number resumeJob | running && stage == JobPaused]
  , pause (jhPauseReason header)
  , panel (device (jhModel header))
      [ facts
          [ ("Версия", str (jhVersionNo header))
          , ("Сборщик", jhAssigneeName header)
          , ("План", str (jhPlannedQty header))
          , ("Факт", str (jhProducedQty header))
          , ("Начало", maybe "-" moment (jStartedAt item))
          , ("Завершение", maybe "-" moment (jFinishedAt item))
          ]
      ]
  , panel "Материалы" [materialTable (jMaterials item)]
  , panel "Проверки и доработки" $
      if null (jChecks item)
        then [empty "Проверок пока нет"]
        else map (checkGroup (selectedCheck props) running) (jChecks item)
  , closurePanel number running item
  ]
  where
    number = jobNumber props
    header = jJob item
    stage = jhStatus header
    running = isNothing (jhPauseReason header)

checkGroup :: Text -> Bool -> JobCheck -> V p m a
checkGroup selected running item = box group
  [ inspection (jcNumber item) (jcInspection item)
  , if running && iFollowUp (jcInspection item) == NeedsAssignment
      then mountWithProps_ (ms ("assign" <> number)) item assignRework
      else blank
  ]
  where
    number = str (jcNumber item)
    group = if selected == number then "group selected" else "group"

closurePanel :: DocumentNumber -> Bool -> Job -> V p m a
closurePanel number running item = panel "Сверка и закрытие"
  [ facts
      [ ("Учтено", str (jAccountedQty item) <> " из " <> str (jhProducedQty header))
      , ("Принято", str (jAcceptedQty item) <> " из " <> str (jhGoodQty header))
      , ("Открытых доработок", str (jOpenReworks item))
      ]
  , case jClosure item of
      ReadyToClose | running -> mountWithProps_ "close" number completeJob
      CannotClose problem    -> hint problem
      _                      -> blank
  ]
  where
    header = jJob item
