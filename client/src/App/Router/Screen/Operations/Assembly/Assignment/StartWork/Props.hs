{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Assembly.Assignment.StartWork.Props where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Assembly.Assignment.Route
import           App.Type
import           App.Utility


type StartWorkProps = WorkRoute

formSpec :: StartWorkProps -> Form
formSpec target =
  simple label [] [] (const (Request "POST" (assignmentUrl target <> "/start") Nothing))
  where
    label = case target of
      JobRoute _    -> "Начать сборку"
      ReworkRoute _ -> "Начать доработку"
