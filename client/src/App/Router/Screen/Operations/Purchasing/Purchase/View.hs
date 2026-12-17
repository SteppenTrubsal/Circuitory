{-# LANGUAGE OverloadedStrings #-}
module App.Router.Screen.Operations.Purchasing.Purchase.View where

import           App.Router.Screen.Operations.Purchasing.Purchase.Action
import           App.Router.Screen.Operations.Purchasing.Purchase.CancelPurchase
import           App.Router.Screen.Operations.Purchasing.Purchase.Model
import           App.Router.Screen.Operations.Purchasing.Purchase.Props
import           App.Router.Screen.Operations.Shared.Receive
import           App.Router.Screen.Operations.Shared.Receive.Props               (ReceiveProps (ReceiveProps))
import           App.Router.Screen.Shared.Doc
import           App.Type
import           App.Utility

import           Control.Lens                                                    ((^.))

import           Data.List.NonEmpty                                              (toList)

import           Miso.String                                                     (ms)
import           Miso.Types                                                      (mountWithProps_, vfrag, vprops)

import           Protocol
import           Protocol.Purchase


viewPurchase :: PurchaseModel -> V PurchaseProps PurchaseModel PurchaseAct
viewPurchase model = vprops $ \props -> remote Load (model ^. purchase) (purchaseCard props)

purchaseCard :: PurchaseProps -> Purchase -> V p m a
purchaseCard props item = vfrag
  [ title ("Закупка №" <> str number) $
      [status stage] ++ [mountWithProps_ "cancel" number cancelPurchase | stage == Ordered]
  , panel "Поставка"
      [ contactInfo (pSupplier item)
      , facts
          [ ("Создана", day (pCreatedOn item))
          , ("Ожидается", day (pExpectedOn item))
          , ("Менеджер", pManagerName item)
          ]
      ]
  , panel "Позиции"
      [ table ["Компонент", "Заказано", "Принято", "Осталось", "Цена", "Сумма", "Поступления", ""]
          (map (purchaseLine props stage) (toList (pLines item)))
      , facts [("Итого", money (pTotalAmount item))]
      ]
  ]
  where
    number = purchaseNumber props
    stage = pStatus item

purchaseLine :: PurchaseProps -> PurchaseStatus -> PurchaseLine -> [V p m a]
purchaseLine props stage item =
  [ txt (itemName part)
  , txt (decimal (plQuantity item))
  , txt (decimal (plReceivedQty item))
  , txt (decimal remaining)
  , txt (money (plUnitPrice item))
  , txt (money (plAmount item))
  , expanded "История"
      [table ["Дата", "Количество", "Кладовщик"] (map receiptRow (plReceipts item))]
  , if canReceive props && elem stage [Ordered, PartiallyReceived] && isPositive remaining
      then mountWithProps_ (ms key) (ReceiveProps (purchaseNumber props) part remaining) receive
      else blank
  ]
  where
    part = plComponent item
    remaining = plRemainingQty item
    key = "receive" <> encodeParam (iSku part)

receiptRow :: Receipt -> [V p m a]
receiptRow item =
  [ txt (moment (rOccurredAt item))
  , txt (decimal (rQuantity item))
  , txt (rStorekeeperName item)
  ]
