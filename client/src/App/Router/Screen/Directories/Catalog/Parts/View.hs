{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Directories.Catalog.Parts.View where

import           App.Router.Screen.Directories.Catalog.PartForm
import           App.Router.Screen.Directories.Catalog.Parts.Action
import           App.Router.Screen.Directories.Catalog.Parts.Model
import           App.Router.Screen.Table                            (listing)
import           App.Type
import           App.Utility

import           Control.Lens                                       ((^.))

import           Data.Text                                          (Text)

import           Miso.Types                                         (mountWithProps_, ms)

import           Protocol.Catalog


viewParts :: PartsModel -> V Page PartsModel PartsAct
viewParts model = remote Load (model ^. parts) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "Компонентов пока нет"
    []
    False
    ["Артикул", "Название", "Единица", ""]
    (map partRow rows)

partRow :: Part -> (Text, Text, Bool, [V p m a])
partRow part =
  ( pSku part <> " " <> pName part
  , ""
  , False
  , [ txt (pSku part)
    , txt (pName part)
    , txt (pUnitName part)
    , mountWithProps_ (ms ("edit" <> encodeParam (pSku part))) (Just part) partForm
    ]
  )
