{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Directories.Catalog.DeviceCard.View where

import           App.Router.Screen.Directories.Catalog.DeviceCard.Action
import           App.Router.Screen.Directories.Catalog.DeviceCard.BomDraft
import           App.Router.Screen.Directories.Catalog.DeviceCard.BomDraft.Props (BomDraftProps (BomDraftProps))
import           App.Router.Screen.Directories.Catalog.DeviceCard.Model
import           App.Router.Screen.Directories.Catalog.DeviceCard.NewBom
import           App.Router.Screen.Directories.Catalog.DeviceCard.NewBom.Props   (NewBomProps (NewBomProps))
import           App.Router.Screen.Directories.Catalog.DeviceCard.Props
import           App.Router.Screen.Directories.Catalog.DeviceCard.ReleaseBom
import           App.Router.Screen.Directories.Catalog.ModelForm
import           App.Router.Screen.Directories.Catalog.Route
import           App.Type
import           App.Utility

import           Control.Applicative                                             ((<|>))
import           Control.Lens                                                    ((^.))

import           Data.List                                                       (find, sortOn)
import           Data.Maybe                                                      (fromMaybe, listToMaybe)
import           Data.Ord                                                        (Down (..))
import           Data.Text                                                       (Text)

import           Miso.Html.Element                                               (div_)
import           Miso.Types                                                      (mountWithProps_, vfrag, vprops)

import           Protocol.Catalog


viewDeviceCard :: DeviceCardModel -> V DeviceCardProps DeviceCardModel DeviceCardAct
viewDeviceCard model = vprops $ \props ->
  remote Load (model ^. deviceDetails) (renderDevice props)

renderDevice :: DeviceCardProps -> DeviceDetail -> V p m a
renderDevice props details = vfrag
  [ title (ddCode details <> " · " <> ddName details)
      [ mountWithProps_ "edit" (Just details) modelForm ]
  , hint (fromMaybe "" (ddDesc details))
  , composition props (ddVersions details)
  ]

composition :: DeviceCardProps -> [Version] -> V p m a
composition (DeviceCardProps code selected) versions =
  panel "Состав изделия"
    [ mountWithProps_ "new" (NewBomProps code next) newBom
    , case selectVersion selected ordered of
        Nothing  -> empty "Состав ещё не задан"
        Just bom -> versionPanel code ordered bom
    ]
  where
    ordered = sortOn (Down . vVersionNo) versions
    next = maybe 1 ((+ 1) . vVersionNo) (listToMaybe ordered)

selectVersion :: Text -> [Version] -> Maybe Version
selectVersion selected versions =
      find ((== selected) . str . vVersionNo) versions
  <|> find vReleased versions
  <|> listToMaybe versions

versionPanel :: Text -> [Version] -> Version -> V p m a
versionPanel code versions bom =
  box "versions"
    [ tabs (versionPath code) (str (vVersionNo bom)) (map versionTab versions)
    , div_ []
        [ table
            ["Артикул", "Компонент", "Норма на устройство", "Единица"]
            (map itemRow (vItems bom))
        , versionActions code bom
        ]
    ]

versionTab :: Version -> (Text, Text)
versionTab bom = (number, "Версия " <> number <> statusLabel)
  where
    number = str (vVersionNo bom)
    statusLabel = if vReleased bom then " · Утверждена" else " · Черновик"

itemRow :: BomItem -> [V p m a]
itemRow item =
  [ txt (biSku item)
  , txt (biName item)
  , txt (decimal (biQty item))
  , txt (biUnit item)
  ]

versionActions :: Text -> Version -> V p m a
versionActions code bom
  | vReleased bom = hint "Утверждённая версия доступна только для чтения"
  | otherwise = box "actions" $
      mountWithProps_ "draft" (BomDraftProps code bom) bomDraft :
      [ mountWithProps_ "release" (BomAddress code (vVersionNo bom)) releaseBom
      | not (null (vItems bom))
      ]
