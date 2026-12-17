{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Assembly.Assignment.Output.Props where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Assembly.Assignment.Route
import           App.Type
import           App.Utility

import           Protocol.Production                                    (Output (..))


data OutputProps = OutputProps
  { assignment      :: WorkRoute
  , availableOutput :: Int
  }
  deriving (Eq)

formSpec :: OutputProps -> Form
formSpec (OutputProps target available) =
  checked "Завершить сборку и передать на проверку" []
    [ Fixed "Доступно" (str available)
    , Entry "qty" "Фактический выпуск" "number" True
    , Fixed "После передачи" "Дополнить выпуск этой партии нельзя"
    ]
    (\values -> post path . Output <$> integerField values "qty")
  where
    path = assignmentUrl target <> "/finish"
