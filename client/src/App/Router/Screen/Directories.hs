{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Directories (directories) where

import           App.Router.Screen.Directories.Catalog
import           App.Router.Screen.Directories.Partners
import           App.Type


directories :: Page -> Maybe (V p m a)
directories page = case segments page of
  ["clients"]     -> Just (clients page)
  ["suppliers"]   -> Just (suppliers page)
  ["components"]  -> Just (componentCatalog page)
  "models" : rest -> Just (modelCatalog page rest)
  _               -> Nothing
