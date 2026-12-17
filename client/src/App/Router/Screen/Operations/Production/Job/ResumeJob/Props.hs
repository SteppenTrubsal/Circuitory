{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Production.Job.ResumeJob.Props where

import           App.Router.Screen.Editor
import           App.Utility

import           Protocol                 (DocumentNumber)


type ResumeJobProps = DocumentNumber

formSpec :: ResumeJobProps -> Form
formSpec number =
  simple "Возобновить партию" []
    [ Fixed "Партия" ("№" <> str number) ]
    (const (Request "POST" path Nothing))
  where
    path = "/auth/leader/job/" <> str number <> "/resume"
