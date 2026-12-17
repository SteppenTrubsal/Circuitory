{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Check (check) where

import           App.Router.Screen.Operations.Check.CheckHistory
import           App.Router.Screen.Operations.Check.CheckQueue
import           App.Router.Screen.Operations.Check.CheckResult
import           App.Router.Screen.Operations.Check.CheckTarget
import           App.Router.Utility
import           App.Type
import           App.Utility                                     hiding (check)

import           Data.Text                                       (Text)

import           Miso.Types                                      (mountWithProps_, vfrag)

import           Protocol


check :: Page -> [Text] -> V p m a
check page [] = vfrag
  [ title "Контроль качества" [orderFilter page "/quality"]
  , tabs (tabBase page "/quality") tab [("queue", "К проверке"), ("history", "История")]
  , if tab == "history"
      then mountWithProps_ "history" page checkHistory
      else mountWithProps_ "queue" page checkQueue
  ]
  where
    tab = selectedTab page "queue"

check _ ["checks", raw] | Just number <- parseNumber raw =
  back "/quality?tab=history" "История"
    [ mountWithProps_ "result" number checkResult ]

check _ [kind, raw] | Just target <- parseWork kind raw =
  back "/quality" "К проверке"
    [ mountWithProps_ "check" target checkTarget ]

check _ _ = notFound
