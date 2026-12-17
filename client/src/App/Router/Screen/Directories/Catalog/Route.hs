{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Directories.Catalog.Route where

import           App.Utility.Route (encodeParam)

import           Data.Text         (Text)


partsUrl, modelsUrl :: Text
partsUrl  = "/auth/leader/component"
modelsUrl = "/auth/leader/model"

modelUrl :: Text -> Text
modelUrl code = modelsUrl <> "/" <> encodeParam code

modelPath :: Text -> Text
modelPath code = "/models/" <> encodeParam code

versionPath :: Text -> Text
versionPath code = modelPath code <> "?bom="
