{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Check.CheckTarget.CheckForm.Props where

import           App.Router.Screen.Editor
import           App.Type
import           App.Utility

import           Data.Text                (Text)

import           Protocol.Production      (Check (..))


data CheckFormProps = CheckFormProps
  { target    :: WorkRoute
  , canRework :: Bool
  }
  deriving (Eq)

formSpec :: CheckFormProps -> Form
formSpec props = Form "Записать результат проверки" initial
  (pure (Right (Layout inputs []))) (formReq (target props))
  (createdDocument "/quality/checks/") True
  where
    initial = draftOf [("good", "0"), ("rework", "0"), ("scrap", "0")]
    inputs =
      [ Entry "good" "Годно" "count" True
      , if canRework props
          then Entry "rework" "На доработку" "count" True
          else Fixed "На доработку" "0 · Лимит исчерпан"
      , Entry "scrap" "Списано" "count" True
      , Entry "note" "Описание дефекта" "text" False
      ]

formReq :: WorkRoute -> Draft -> Either Text Request
formReq work (Draft values _) = do
  result <- Check
    <$> integerField values "good"
    <*> integerField values "rework"
    <*> integerField values "scrap"
    <*> pure (optional values "note")
  pure $ post (checkUrl work <> "/check") result
