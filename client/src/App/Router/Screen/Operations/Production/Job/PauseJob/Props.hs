{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Production.Job.PauseJob.Props where

import           App.Router.Screen.Editor
import           App.Utility

import           Protocol                 (DocumentNumber)


type PauseJobProps = DocumentNumber

formSpec :: PauseJobProps -> Form
formSpec number =
  simple "Приостановить партию" []
    [ Fixed "Партия" ("№" <> str number) ]
    (const (Request "POST" path Nothing))
  where
    path = "/auth/leader/job/" <> str number <> "/pause"
