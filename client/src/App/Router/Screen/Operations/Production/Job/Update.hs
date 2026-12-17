{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Production.Job.Update where

import           App.Router.Screen.Operations.Production.Job.Action
import           App.Router.Screen.Operations.Production.Job.Model
import           App.Router.Screen.Operations.Production.Job.Props
import           App.Type
import           App.Utility

import           Control.Lens                                       ((.=))

import           Miso.Effect                                        (getProps, io)


updateJob :: JobAct -> E JobProps JobModel JobAct
updateJob Load = do
  number <- jobNumber <$> getProps
  job .= Loading
  io (Received <$> readApi ("/auth/leader/job/" <> str number))

updateJob (Received reply) = do
  handleAccess reply
  job .= either Failed Loaded reply
