{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Assembly.Assignment.Route where

import           App.Type
import           App.Utility (workRoute)

import           Data.Text   (Text)


assignmentUrl :: WorkRoute -> Text
assignmentUrl target = "/auth/assembler/assignment/" <> kind <> "/" <> key
  where
    (kind, key) = workRoute target
