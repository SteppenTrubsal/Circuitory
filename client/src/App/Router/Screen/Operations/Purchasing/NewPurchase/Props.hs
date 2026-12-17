{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Purchasing.NewPurchase.Props where

import           App.Router.Screen.Editor
import           App.Router.Screen.Operations.Shared.QuickContact.Props (QuickContactProps (Supplier), directoryUrl)
import           App.Router.Screen.Shared.Doc
import           App.Type                                               (PurchaseDraft, Result)
import           App.Utility

import qualified Data.Map                                               as M
import           Data.Text                                              (Text)

import           Protocol
import           Protocol.Purchase


type NewPurchaseProps = PurchaseDraft

formSpec :: NewPurchaseProps -> Form
formSpec [] = document "Создать закупку" "/purchases/" loadFields formReq
formSpec items = (formSpec []) { seed = Draft M.empty (map toRow items) }
  where
    toRow (sku, qty) = M.fromList [("part", sku), ("qty", quantityText qty)]

loadFields :: IO (Result Layout)
loadFields = do
  suppliers <- contactOptions (directoryUrl Supplier)
  parts <- choices "/auth/sales/component" (\part -> (iSku part, itemName part))
  pure $ do
    contact <- directoryField "supplier" "Поставщик" suppliers
    position <- directoryField "part" "Компонент" parts
    pure $ Layout
      [ contact, Entry "date" "Ожидаемая дата" "date" True ]
      [ position
      , Entry "qty" "Количество" "decimal" True
      , Entry "price" "Закупочная цена" "price" True
      ]

formReq :: Draft -> Either Text Request
formReq (Draft values rows) = do
  partner <- selectedValue values "supplier"
  date <- calendarDay values "date"
  items <- documentRows rows >>= traverse purchaseItem
  pure $ post "/auth/sales/purchase" (NewPurchase partner date items)

purchaseItem :: Values -> Either Text PurchaseItem
purchaseItem row = PurchaseItem
  <$> selectedValue row "part"
  <*> quantityField row "qty"
  <*> priceField row "price"
