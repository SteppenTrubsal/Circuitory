{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Directories.Catalog.DeviceCard.ReleaseBom.Props where

import           App.Router.Screen.Editor
import           App.Type
import           App.Utility


type ReleaseBomProps = BomAddress

formSpec :: ReleaseBomProps -> Form
formSpec address@(BomAddress _ number) =
  simple "Утвердить состав" []
    [ Fixed ("Состав №" <> str number) "После утверждения строки нельзя изменить" ]
    (const (Request "POST" (bomPath address <> "/release") Nothing))
