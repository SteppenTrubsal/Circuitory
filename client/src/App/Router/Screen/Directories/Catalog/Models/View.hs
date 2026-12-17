{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Directories.Catalog.Models.View where

import           App.Router.Screen.Directories.Catalog.Models.Action
import           App.Router.Screen.Directories.Catalog.Models.Model
import           App.Router.Screen.Directories.Catalog.Route
import           App.Router.Screen.Table                             (listing)
import           App.Type
import           App.Utility

import           Control.Lens                                        ((^.))

import           Data.Maybe                                          (fromMaybe)
import           Data.Text                                           (Text)

import           Protocol.Catalog


viewModels :: ModelsModel -> V Page ModelsModel ModelsAct
viewModels model = remote Load (model ^. models) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "Моделей пока нет"
    []
    False
    ["Код", "Название", "Описание", "Утверждённая версия"]
    (map modelRow rows)

modelRow :: DeviceSummary -> (Text, Text, Bool, [V p m a])
modelRow summary =
  ( dsCode summary <> " " <> dsName summary
  , ""
  , False
  , [ link (modelPath (dsCode summary)) (dsCode summary)
    , txt (dsName summary)
    , txt (fromMaybe "-" (dsDesc summary))
    , txt (maybe "-" str (dsLatest summary))
    ]
  )
