{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Materials.ReturnParts.Props where

import           App.Router.Screen.Editor
import           App.Router.Screen.Shared.Doc  (itemName)
import           App.Router.Screen.Shared.Work (workLabel, workPath)
import           App.Utility

import           Data.Text                     (Text)

import           Protocol                      (iSku)
import           Protocol.Warehouse


type ReturnPartsProps = IssueLine

formSpec :: ReturnPartsProps -> Form
formSpec line =
  checked "Вернуть" []
    [ Fixed "Задание" (workLabel (ilWork line))
    , Fixed "Компонент" (itemName (ilComponent line))
    , Fixed "Можно вернуть" (decimal (ilReturnLimit line))
    , Entry "qty" "Количество" "decimal" True
    ]
    (formReq line)

formReq :: ReturnPartsProps -> Values -> Either Text Request
formReq line values = do
  qty <- quantityField values "qty"
  pure $ post path (Transfer (iSku (ilComponent line)) qty)
  where
    path = "/auth/warehouse/" <> workPath (ilWork line) <> "/return"
