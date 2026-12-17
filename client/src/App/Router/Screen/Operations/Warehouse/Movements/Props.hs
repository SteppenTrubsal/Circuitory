{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Movements.Props where

import           App.Type
import           App.Utility

import           Data.Text   (Text)


stockCategory :: Page -> Text
stockCategory page
  | param page "type" == "products" = "products"
  | otherwise                       = "components"

historyKeys :: [Text]
historyKeys = ["orderNumber", "sku", "model"]

historyUrl :: Page -> Text
historyUrl page = "/auth/warehouse/history?type=" <> stockCategory page <> params
  where
    params = mconcat
      [ "&" <> key <> "=" <> encodeParam (decodeSearch raw)
      | key <- historyKeys
      , let raw = param page key
      , raw /= ""
      ]
