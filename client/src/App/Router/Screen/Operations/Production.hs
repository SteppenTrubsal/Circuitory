{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Production (production) where

import           App.Router.Screen.Operations.Production.Job
import           App.Router.Screen.Operations.Production.Job.Props
import           App.Router.Screen.Operations.Production.Jobs
import           App.Router.Screen.Operations.Production.PlanQueue
import           App.Router.Screen.Operations.Production.Reworks
import           App.Router.Utility
import           App.Type
import           App.Utility

import           Data.Text                                         (Text)

import           Miso.Types                                        (mountWithProps_, vfrag)

import           Protocol


production :: Page -> [Text] -> V p m a
production page [] = vfrag
  [ title "Производство" []
  , tabs "/production?tab=" tab
      [ ("plan", "К планированию")
      , ("jobs", "Задания")
      , ("reworks", "Доработки")
      ]
  , case tab of
      "jobs"    -> mountWithProps_ "jobs" page jobs
      "reworks" -> mountWithProps_ "reworks" page reworks
      _         -> mountWithProps_ "plan" page planQueue
  ]
  where
    tab = selectedTab page "plan"

production page ["jobs", raw] | Just number <- parseNumber raw =
  back "/production?tab=jobs" "Задания"
    [ mountWithProps_ "job" (JobProps number (param page "check")) job ]

production _ _ = notFound
