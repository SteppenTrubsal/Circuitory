{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Directories.Catalog.ModelForm.Props where

import           App.Router.Screen.Directories.Catalog.Route
import           App.Router.Screen.Editor
import           App.Router.Screen.Shared.Doc                (upsert)
import           App.Utility

import           Data.Maybe                                  (fromMaybe)
import           Data.Text                                   (Text)

import           Protocol.Catalog


type ModelFormProps = Maybe DeviceDetail

formSpec :: ModelFormProps -> Form
formSpec old =
  ( simple (maybe "Новая модель" (const "Изменить") old) (seedValues old)
      [ Entry "code" "Код" "text" True
      , Entry "name" "Название" "text" True
      , Entry "info" "Описание" "text" False
      ]
      (formReq old)
  )
  { destination = afterSave old }

seedValues :: ModelFormProps -> [(Text, Text)]
seedValues Nothing      = []
seedValues (Just model) =
  [ ("code", ddCode model)
  , ("name", ddName model)
  , ("info", fromMaybe "" (ddDesc model))
  ]

formReq :: ModelFormProps -> Values -> Request
formReq old values =
  payload method path $ ModelInput
    (trim values "code")
    (trim values "name")
    (optional values "info")
  where
    (method, path) = upsert ddCode modelsUrl old

afterSave :: ModelFormProps -> Destination
afterSave old (Draft values _) _
  | fmap ddCode old == Just code = Right RefreshPage
  | otherwise                    = Right (GoTo (modelPath code))
  where
    code = trim values "code"
