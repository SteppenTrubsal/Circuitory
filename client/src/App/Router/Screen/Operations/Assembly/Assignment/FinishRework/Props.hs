{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Assembly.Assignment.FinishRework.Props where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Assembly.Assignment.Route
import           App.Type
import           App.Utility


data FinishReworkProps = FinishReworkProps
  { assignment :: WorkRoute
  , reworkQty  :: Int
  }
  deriving (Eq)

formSpec :: FinishReworkProps -> Form
formSpec (FinishReworkProps target qty) =
  simple ("Передать все " <> str qty <> " шт. на повторную проверку") [] []
    (const (Request "POST" (assignmentUrl target <> "/finish") Nothing))
