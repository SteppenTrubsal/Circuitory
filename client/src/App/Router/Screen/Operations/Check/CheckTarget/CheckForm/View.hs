{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Check.CheckTarget.CheckForm.View where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Check.CheckTarget.CheckForm.Action
import           App.Router.Screen.Operations.Check.CheckTarget.CheckForm.Model
import           App.Router.Screen.Operations.Check.CheckTarget.CheckForm.Props
import           App.Type
import           App.Utility

import           Control.Lens                                                    ((^.))

import           Data.Maybe                                                      (fromMaybe)

import           Miso.Types                                                      (vprops)


viewCheckForm :: CheckFormModel -> V CheckFormProps CheckFormModel CheckFormAct
viewCheckForm model
  | model ^. reviewing = confirmation (model ^. editor)
  | otherwise = vprops $ \props ->
      renderEditor (formSpec props) (model ^. editor) CheckFormAct

confirmation :: Editor -> V p m CheckFormAct
confirmation state = panel "Проверьте результат"
  [ facts
      [ ("Годно", value values "good")
      , ("На доработку", value values "rework")
      , ("Списано", value values "scrap")
      , ("Описание дефекта", fromMaybe "-" (optional values "note"))
      ]
  , alert "После записи результат нельзя изменить"
  , if busy state
      then hint "Отправляем…"
      else box "actions"
        [ button "Исправить" (CheckFormAct Close)
        , button "Подтвердить" (CheckFormAct Submit)
        ]
  ]
  where
    Draft values _ = draft state
