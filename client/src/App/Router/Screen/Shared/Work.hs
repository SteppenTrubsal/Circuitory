{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Shared.Work where

import           App.Router.Screen.Shared.Doc
import           App.Type
import           App.Utility

import           Data.Text                    (Text)

import           Protocol
import           Protocol.Production


workKind :: Work -> Text
workKind Assembly{}   = "job"
workKind RepairWork{} = "rework"

workNumber :: Work -> Text
workNumber (Assembly key _)   = str key
workNumber (RepairWork key _) = str key

workLabel, workPath :: Work -> Text
workLabel work = kindName (workKind work) <> " №" <> workNumber work
workPath work = workKind work <> "/" <> workNumber work

workStatus :: Work -> V p m a
workStatus (Assembly _ stage)   = status stage
workStatus (RepairWork _ stage) = status stage

workPaused :: Work -> Bool
workPaused (Assembly _ JobPaused) = True
workPaused _                      = False

workTab :: Work -> Text
workTab (Assembly _ OnQualityControl)  = "sent"
workTab (RepairWork _ AwaitingCheck)   = "sent"
workTab (Assembly _ JobCompleted)      = "completed"
workTab (RepairWork _ ReworkCompleted) = "completed"
workTab _                              = "active"

checkKind :: CheckSource -> Text
checkKind InitialCheck{} = "job"
checkKind Recheck{}      = "rework"

checkNumber :: CheckSource -> Text
checkNumber (InitialCheck key) = str key
checkNumber (Recheck _ r)      = str r

checkPath :: CheckSource -> Text
checkPath x = checkKind x <> "/" <> checkNumber x
