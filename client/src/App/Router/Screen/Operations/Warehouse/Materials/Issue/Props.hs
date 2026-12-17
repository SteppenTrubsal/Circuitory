{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Warehouse.Materials.Issue.Props where

import           App.Router.Screen.Editor
import           App.Router.Screen.Shared.Doc  (itemName)
import           App.Router.Screen.Shared.Work (workLabel, workPath)
import           App.Utility

import           Data.Text                     (Text)

import           Protocol                      (iSku)
import           Protocol.Warehouse


type IssueProps = IssueLine

formSpec :: IssueProps -> Form
formSpec line =
  checked "Выдать" []
    [ Fixed "Задание" (workLabel (ilWork line))
    , Fixed "Компонент" (itemName (ilComponent line))
    , Fixed "На складе" (decimal (ilOnHand line))
    , Entry "qty" "Количество" "decimal" True
    ]
    (formReq line)

formReq :: IssueProps -> Values -> Either Text Request
formReq line values = do
  qty <- quantityField values "qty"
  pure $ post path (Transfer (iSku (ilComponent line)) qty)
  where
    path = "/auth/warehouse/" <> workPath (ilWork line) <> "/issue"
