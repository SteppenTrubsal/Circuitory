{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Purchasing.Purchases.View where

import           App.Router.Screen.Operations.Purchasing.Purchases.Action
import           App.Router.Screen.Operations.Purchasing.Purchases.Model
import           App.Router.Screen.Table                                  (listing, openOptions)
import           App.Type
import           App.Utility

import           Control.Lens                                             ((^.))

import           Data.List                                                (sortOn)
import           Data.Text                                                (Text)

import           Protocol
import           Protocol.Purchase


viewPurchases :: PurchasesModel -> V Page PurchasesModel PurchasesAct
viewPurchases model = remote Load (model ^. purchases) $ \rows ->
  listing
    (model ^. filters)
    Filter
    Load
    "Закупок пока нет"
    (openOptions ["ordered", "partial", "received", "cancelled"])
    True
    ["Закупка", "Поставщик", "Менеджер", "Ожидается", "Получено строк", "Статус"]
    (map purchaseRow (sortOn (\x -> (psExpectedOn x, psNumber x)) rows))

purchaseRow :: PurchaseSummary -> (Text, Text, Bool, [V p m a])
purchaseRow item =
  ( number <> " " <> psSupplierName item <> " " <> psManagerName item
  , wireCode (psStatus item)
  , psOverdue item
  , [ link ("/purchases/" <> number) ("№" <> number)
    , txt (psSupplierName item)
    , txt (psManagerName item)
    , due (psExpectedOn item) (psOverdue item)
    , txt (str (psReceivedLines item) <> " из " <> str (psLineCount item))
    , status (psStatus item)
    ]
  )
  where
    number = str (psNumber item)
