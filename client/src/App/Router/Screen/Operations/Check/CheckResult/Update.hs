{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Check.CheckResult.Update where

import           App.Router.Screen.Operations.Check.CheckResult.Action
import           App.Router.Screen.Operations.Check.CheckResult.Model
import           App.Type
import           App.Utility

import           Control.Lens                                          ((.=))

import           Miso.Effect                                           (getProps, io)

import           Protocol                                              (DocumentNumber)


updateCheckResult :: CheckResultAct -> E DocumentNumber CheckResultModel CheckResultAct
updateCheckResult Load = do
  number <- getProps
  report .= Loading
  io (Received <$> readApi ("/auth/quality/check/" <> str number))

updateCheckResult (Received reply) = do
  handleAccess reply
  report .= either Failed Loaded reply
