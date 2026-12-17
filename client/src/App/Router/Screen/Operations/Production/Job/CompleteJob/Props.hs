{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Production.Job.CompleteJob.Props where

import           App.Router.Screen.Editor
import           App.Utility

import           Protocol                 (DocumentNumber)


type CompleteJobProps = DocumentNumber

formSpec :: CompleteJobProps -> Form
formSpec number =
  simple "Остатки сверены, закрыть" []
    [ Fixed "Партия" ("№" <> str number) ]
    (const (Request "POST" path Nothing))
  where
    path = "/auth/leader/job/" <> str number <> "/complete"
