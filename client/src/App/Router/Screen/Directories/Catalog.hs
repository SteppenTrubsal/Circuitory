{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Directories.Catalog (componentCatalog, modelCatalog) where

import           App.Router.Screen.Directories.Catalog.DeviceCard
import           App.Router.Screen.Directories.Catalog.DeviceCard.Props
import           App.Router.Screen.Directories.Catalog.ModelForm
import           App.Router.Screen.Directories.Catalog.Models
import           App.Router.Screen.Directories.Catalog.PartForm
import           App.Router.Screen.Directories.Catalog.Parts
import           App.Router.Utility
import           App.Type
import           App.Utility

import           Data.Text                                              (Text)

import           Miso.Types                                             (mountWithProps_, vfrag)


componentCatalog :: Page -> V p m a
componentCatalog page = vfrag
  [ title "Компоненты" [mountWithProps_ "new" Nothing partForm]
  , mountWithProps_ "parts" page parts
  ]

modelCatalog :: Page -> [Text] -> V p m a
modelCatalog page [] = vfrag
  [ title "Модели и составы" [mountWithProps_ "new" Nothing modelForm]
  , mountWithProps_ "models" page models
  ]
modelCatalog page [raw] =
  back "/models" "Модели и составы"
    [ mountWithProps_ "model" props deviceCard ]
  where
    props = DeviceCardProps (decodeSegment raw) (param page "bom")
modelCatalog _ _ = notFound
