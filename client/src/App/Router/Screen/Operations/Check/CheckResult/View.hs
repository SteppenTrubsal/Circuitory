{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Check.CheckResult.View where

import           App.Router.Screen.Operations.Check.CheckResult.Action
import           App.Router.Screen.Operations.Check.CheckResult.Model
import           App.Router.Screen.Shared.Inspect                      (inspection)
import           App.Type
import           App.Utility

import           Control.Lens                                          ((^.))

import           Miso.Types                                            (vfrag, vprops)

import           Protocol                                              (DocumentNumber)
import           Protocol.Production


viewCheckResult :: CheckResultModel -> V DocumentNumber CheckResultModel CheckResultAct
viewCheckResult model = vprops $ \number -> remote Load (model ^. report) $ \item ->
  vfrag
    [ title (device (crModel item)) [orderLink (crOrderNumber item)]
    , panel ("Партия №" <> str (crJobNumber item))
        [ inspection number (crInspection item)
        , maybe blank sourceLink (crSourceCheckNumber item)
        ]
    ]
  where
    sourceLink number = link ("/quality/checks/" <> str number) "Исходная проверка"
